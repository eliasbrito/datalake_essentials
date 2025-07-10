# BIBLIOTECAS PADRÃO
from datetime import date, datetime
import pandas as pd
import os
import json
import pytz
import functions_helps as func_help
import awswrangler as wr
import logging
import boto3
from botocore.exceptions import ClientError
import importlib


# Take values for variables from environment variables. They are composed at startup moment when terrafor create the resource
raw_bucket_name = os.environ['INGESTION_BUCKET_NAME']
brt = pytz.timezone('America/Sao_Paulo')
DYNAMO_TABLE_NAME_CONFIG_INGESTION = os.environ["DYNAMO_TABLE_NAME_CONFIG_INGESTION"]
region_name = os.environ['REGION']

# Basic logging configuration
logger = logging.getLogger()
logger.setLevel(logging.INFO)


def incremental_extraction(last_execution_date,last_extraction_date, connection_parameters, table_name, column_insert, column_update, raw_bucket_name, source_name, dtini, dtfim,region_name,chunk_size, extraction_period, pk, sk, query_especifica,rdbms):
    """ 
    Função dedicada a implementação da extração incremental dos dados da mysql da Amveb 
    baseado na coluna de data de criação do registro na tabela de origem

    Args:
        extract_date (<class 'datetime.datetime'>): Datetime da data que devem ser extraídos os dados
        connection_parameters (_type_): Dicionário com os parâmetros para conexão com o banco de dados
        table_name (string): Nome da tabela que deve ser extraída
        update_column_name (string): Nome da coluna que possui a informação de data de atualização do registro no banco
        raw_bucket_name (string): URI do S3 e path onde o dado deve ser escrito depois de extraído
        source_name (string): Nome da área de negócio que o dado faz parte no 
        dtype (_type_): Dicionário com mapeamento de coluna e tipagem que deve ser escrita

    Raises:
        e: Exeption é capiturada para log e encerramento da conexão com o banco e é levantada 
        novamente para sinalizar o erro até o stepfunctions

    Returns:
        _type_: Dicionário com informações de sucesso para o ECS e Stepfunctions poderem finalizar com sucesso
    """
    try:
        """
          Esta instrução existe para deixar de forma genéria a execução. 
        """
        conn = None
        # Convert chunksite to int
        chunk_size_int = int(chunk_size)
        # Transform timezone to Brazilian pattern 
        brt = pytz.timezone('America/Sao_Paulo')
        # Calculates if the process needs to be executed or not
        dtini, dtfim = func_help.calculate_load_period(last_execution_date)
        
        util_path = None 

        # Map wrangler reader for each RDBMS
        wr_query_reader = {
            "mysql": wr.mysql.read_sql_query,
            "mssql": wr.sqlserver.read_sql_query,
            "postgresql": wr.postgresql.read_sql_query,
            # Insert here other RDBMS
        }

        # Map dtypes between RDBMS types and Athena Parquet tyes for each RDBMS
        dtype_creator = {
            "mysql": func_help.create_dtype_from_mysql,
            "mssql": func_help.create_dtype_from_mssql,
            "postgresql": func_help.create_dtype_from_postgresql,
            # Insert here other RDBMS
        }
        
        # Convert RDBMS types to Athena Parquet Types
        col_types, dtype_map = dtype_creator[rdbms](connection_parameters, table_name)
        
        new_last_extraction_date =  datetime.strptime(last_extraction_date, '%Y-%m-%d %H:%M:%S')  # converte de string para data a maior data encontrada no último dataframe executado
        
        # Import the specif module to RDBMS
        engine_module = importlib.import_module(f"db_engines.{rdbms}_engine")

        # Connect using the specif module to the RDBMS
        conn = engine_module.connect(connection_parameters)
        
        # Create generic query command to the specif RDBMS
        query = engine_module.build_incremental_query(table_name, column_insert, column_update, dtini, dtfim)
        
        if query_especifica:
            try:
                modulo = importlib.import_module(f"table_processors.{table_name}")
                query =  modulo.query_builder(column_insert,column_update,dtini,dtfim)
                col_types, dtype_map = modulo.create_specifc_dtype(connection_parameters)
            except ModuleNotFoundError:
                print(f"Nenhum processador encontrado para a tabela '{table_name}'")
            except AttributeError:
                print(f"O módulo '{table_name}' não define a função processar")

        print(query)
        
        # Reading data with chunk size
        read_fn = wr_query_reader.get(rdbms)
        if read_fn is None:
            raise ValueError(f"SGBD '{rdbms}' não suportado.")

        dfi = read_fn(sql=query, con=conn, chunksize=chunk_size_int)

        
        for df in dfi:
            if not df.empty:


                # 2. Corrige binários e define schema pyarrow
                df_corrigido, dtype_dict = func_help.prepare_for_athena_parquet(df, col_types, dtype_map, rdbms)

                # 3. Pega a data mais recente
                date_max_df = df_corrigido.iloc[0]['reference_date']
                if date_max_df > new_last_extraction_date:
                    new_last_extraction_date = date_max_df

                logger.info(f"Lendo {len(df_corrigido)} linhas.")

                # 4. Define path
                time_path = func_help.get_time_path()
                if extraction_period in ["24:00", "1D"]:
                    path = f"s3://{raw_bucket_name}/{source_name}/{table_name}/{date.today().strftime('%Y/%m/%d')}"
                    erro_path = f"s3://{raw_bucket_name}/{source_name}/{table_name}/erro/{date.today().strftime('%Y/%m/%d')}"
                else:
                    path = f"s3://{raw_bucket_name}/{source_name}/{table_name}/{date.today().strftime('%Y/%m/%d')}/{time_path}"
                    erro_path = f"s3://{raw_bucket_name}/{source_name}/{table_name}/erro/{date.today().strftime('%Y/%m/%d')}/{time_path}"

                util_path = func_help.write_data_to_s3(df_corrigido, path, dtype_dict, erro_path)

        banco = source_name.lower()

        if '.' in table_name:
            parts_table = table_name.split('.')
            tabela = parts_table[1]
        else:
            tabela = table_name  

        if conn:
            conn.close()

        dynamodb_client = boto3.client("dynamodb", region_name=region_name)

        new_last_extraction_date = new_last_extraction_date.strftime('%Y-%m-%d %H:%M:%S') # converto para string a maior data do df atual
        new_last_execution_date = datetime.now(brt).strftime('%Y-%m-%d %H:%M:%S') # atualiza para data/hora atual a new_last_execution_date


        print(f"formatando new_last_extraction_date {new_last_extraction_date} e new_last_execution_date {new_last_execution_date}") 

        func_help.update_item_dynamodb_processed(
            DYNAMO_TABLE_NAME_CONFIG_INGESTION,
                dynamodb_client,
                pk,
                sk,
                tabela,
                banco,
                new_last_execution_date, 
                new_last_extraction_date,
                dtini,
                dtfim,
                "incremental",
                util_path
            )

    except Exception as e:
        #logger.error("Erro incremental extraction:", e)
        logger.error(f"Erro incremental extraction: {e}")
        if conn:
            conn.close()
        raise e


    result = {
        "status": "success",
        "message": f"Extração da tabela: {table_name} data {new_last_execution_date}"
    }

    return result



def full_extraction(last_execution_date,last_extraction_date, connection_parameters, table_name, raw_bucket_name, source_name, region_name,chunk_size, extraction_period, pk, sk):
    """ 
    Função dedicada a implementação da extração full dos dados da mysql 
    

    Args:
        extract_date (<class 'datetime.datetime'>): Datetime da data que devem ser extraídos os dados
        connection_parameters (_type_): Dicionário com os parâmetros para conexão com o banco de dados
        table_name (string): Nome da tabela que deve ser extraída
        update_column_name (string): Nome da coluna que possui a informação de data de atualização do registro no banco
        raw_bucket_name (string): URI do S3 e path onde o dado deve ser escrito depois de extraído
        source_name (string): Nome da área de negócio que o dado faz parte no 
        dtype (_type_): Dicionário com mapeamento de coluna e tipagem que deve ser escrita

    Raises:
        e: Exeption é capiturada para log e encerramento da conexão com o banco e é levantada 
        novamente para sinalizar o erro até o stepfunctions

    Returns:
        _type_: Dicionário com informações de sucesso para o ECS e Stepfunctions poderem finalizar com sucesso
    """
    try:
        """
          Esta instrução existe para deixar de forma genéria a execução. 
        """
        print(f"Executando extração full para a tabela {table_name}")
        chunk_size_int = int(chunk_size)
        brt = pytz.timezone('America/Sao_Paulo')

        #dtini, dtfim = func_help.calculate_load_period(last_execution_date)

        # Verificar se column_update existe e montar a query dinamicamente
#        dtini = "2022-04-01 00:00:00"
        query = f"""
                    SELECT * 
                    FROM {table_name}
                    ;
                """
        print(query)
        
        conn = pymysql.connect(**connection_parameters)
        print("Conexão com banco de dados realizada com sucesso - Full Extraction") 
        
        # 1. Cria dicionário de tipos MySQL + mapeamento Athena
        col_types_mysql, mysql_to_athena_dtype = func_help.create_dtype_from_mysql(connection_parameters, table_name)

        logger.info(f"Iniciando leitura de dados: {table_name}")


        is_empty = True
        
        new_last_extraction_date =  datetime.strptime(last_extraction_date, '%Y-%m-%d %H:%M:%S')  # converte de string para data a maior data encontrada no último dataframe executado

        # Lendo dados com chunck size
        dfi = wr.mysql.read_sql_query(sql=query, con=conn, chunksize = chunk_size_int)
        
        for df in dfi:
            if not df.empty:
                is_empty = False

                # 2. Corrige binários e define schema pyarrow
                df_corrigido, dtype_dict = func_help.prepare_for_athena_parquet(df, col_types_mysql, mysql_to_athena_dtype)


                logger.info(f"Lendo {len(df_corrigido)} linhas.")

                # 4. Define path
                time_path = func_help.get_time_path()
                if extraction_period in ["24:00", "1D"]:
                    path = f"s3://{raw_bucket_name}/{source_name}/{table_name}/{date.today().strftime('%Y/%m/%d')}"
                    erro_path = f"s3://{raw_bucket_name}/{source_name}/{table_name}/erro/{date.today().strftime('%Y/%m/%d')}"
                else:
                    path = f"s3://{raw_bucket_name}/{source_name}/{table_name}/{date.today().strftime('%Y/%m/%d')}/{time_path}"
                    erro_path = f"s3://{raw_bucket_name}/{source_name}/{table_name}/erro/{date.today().strftime('%Y/%m/%d')}/{time_path}"

                util_path = func_help.write_data_to_s3(df_corrigido, path, dtype_dict, erro_path)

        banco = source_name.lower()

        if '.' in table_name:
            parts_table = table_name.split('.')
            tabela = parts_table[1]
        else:
            tabela = table_name  

        conn.close()

        dynamodb_client = boto3.client("dynamodb", region_name=region_name)

        new_last_extraction_date = "" # Vazio, pois não há data do dado mais recente em tabelas full
        new_last_execution_date = datetime.now(brt).strftime('%Y-%m-%d %H:%M:%S') # atualiza para data/hora atual a new_last_execution_date


        print(f"formatando new_last_extraction_date {new_last_extraction_date} e new_last_execution_date {new_last_execution_date}") 

        func_help.update_item_dynamodb_processed(
            DYNAMO_TABLE_NAME_CONFIG_INGESTION,
                dynamodb_client,
                pk,
                sk,
                tabela,
                banco,
                new_last_execution_date, 
                new_last_extraction_date,
                "",
                "",
                "incremental",
                util_path
            )

    except Exception as e:
        #logger.error("Erro incremental extraction:", e)
        logger.error(f"Erro incremental extraction: {e}")
        conn.close()
        raise e



def lambda_handler(event, context):
    try:
        # get the event variables, the values ​​of these variables are informed by the first lambda that reads these values ​​from DynamoDB and passes them through the event json
        secret_name =  event['secrets_value_name'] 
        source_name = event['database'].upper()

        pk = event['pk'] 
        sk = event['sk'] 
        table_name = event['table_name'] 
        last_execution_date = event['last_execution_date'] # ultima vez que a extração foi executada
        columns = event["column_updated"]
        column_insert = None
        column_update = None
        if len(columns) > 0:
            column_insert = columns[0]
        if len(columns) > 1:
            column_update = columns[1]
        dtini = event['date_start']
        dtfim = event['date_end']
        last_extraction_date = event['last_extraction_date'] # maior data encontrada no dataframe da última execução
        extraction_type = event['extraction_type']
        extraction_period = event['extraction_period']
        chunk_size =  event['chunk_size']
        query_especifica = None
        query_especifica = event['specific_query']
        rdbms = event['rdbms'].lower()


        
        # get secrets to connect to database
        secret = func_help.get_secret(region_name, secret_name)
        secret = json.loads(secret)

        # Creates a dictionaire with connection parameters
        connection_parameters = {
            "host":secret['host'], 
            "port":secret['port'],
            "user":secret['username'],
            "password":secret['password'],
            "database":secret['database']
        }
        if not last_execution_date:
            last_execution_date = datetime.now() 
        
 


        if extraction_type == "incremental":
            result = incremental_extraction(last_execution_date,last_extraction_date, connection_parameters, table_name, column_insert, column_update, raw_bucket_name, source_name, dtini, dtfim,region_name,chunk_size, extraction_period, pk, sk, query_especifica,rdbms)
        else:
            result = full_extraction(last_execution_date,last_extraction_date,connection_parameters,table_name,raw_bucket_name,source_name, region_name,chunk_size, extraction_period, pk, sk)
        result = {
            "status": "success",
            "message": f"Extração completa da tabela: {table_name}" 
        }
        return result 

    except Exception as e:
        print(f"erro aqui {e}")
        #logger.error("Error job execution:", e)