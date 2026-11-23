# BIBLIOTECAS PADRÃƒO
from datetime import datetime, timedelta, time
import logging
from typing import Any, Dict, List, Tuple


# BIBLIOTECAS DE TERCEIROS
import awswrangler as wr
import pandas as pd
import pytz
import pymysql
import pyarrow as pa
import base64

import boto3
from botocore.exceptions import ClientError

# Configuração do logger
logger = logging.getLogger(__name__)
logger.setLevel(logging.INFO)

def get_time_path():
    """ 
    Esta função foi criada para cargas que tinham a regra de executar de 30 em 30 minutos.
    Ela gera o caminho onde os arquivos extraídos serão armazenados no bucket
    levando em consideração a hora de execução da carga para gerar as pastas
    """

    brasil_tz = pytz.timezone('America/Sao_Paulo')
    now = datetime.now(brasil_tz)

    # Verifica se o minuto é menor que 30
    if now.minute < 30:
        # Se sim, retorna a hora cheia (HH00)
        formatted_time = now.strftime('%H') + '00'
    else:
        # Se não, retorna a hora com "30" (HH30)
        formatted_time = now.strftime('%H') + '30'

    return formatted_time

def calculate_load_period(last_extraction_date):
    """
    Esta função calcula dtini e dtfim conforme regras específicas
    """

    brt = pytz.timezone('America/Sao_Paulo')

    # Converte para datetime no timezone de São Paulo
    last_date = datetime.strptime(last_extraction_date[:10], "%Y-%m-%d").date()
    today = datetime.now(brt).date()

    delta_days = (today - last_date).days

    if delta_days > 1:
        # Intervalo maior que 1 dia: de 00:00:00 de last_date até 23:59:59 do dia anterior a hoje
        data_inicio = brt.localize(datetime.combine(last_date, time.min))
        data_fim = brt.localize(datetime.combine(today - timedelta(days=1), time.max)).replace(microsecond=0)
    else:
        # Menor ou igual a 1 dia: extrai apenas o dia anterior a hoje
        target_date = today - timedelta(days=1)
        data_inicio = brt.localize(datetime.combine(target_date, time.min))
        data_fim = brt.localize(datetime.combine(target_date, time.max)).replace(microsecond=0)

    return data_inicio.strftime('%Y-%m-%d %H:%M:%S'), data_fim.strftime('%Y-%m-%d %H:%M:%S')

def update_item_dynamodb_processed(
    dynamo_table_name: str,
    dynamodb_client: boto3.client,
    pk: str,
    sk: str,
    table_name: str,
    database: str,
    execution_date: str,
    extraction_date: str,
    dtini: str,
    dtfim: str,
    extraction_type: str,
    file_path: str
):
    """
    Atualiza a tabela de parâmetros de carga do DynamoDB com 
    as informações da carga que acabou de ser executada.
    """

    try:
        fields_to_update = {"last_execution_date": str(execution_date)}
        fields_to_update["last_extraction_date"] = str(extraction_date)
        fields_to_update["file_path"] = str(file_path)
       
        if extraction_type in ["full"]:
            fields_to_update["date_start"] = ""
            fields_to_update["date_end"] = ""
        else:
            fields_to_update["date_start"] = dtini
            fields_to_update["date_end"] = dtfim
        # Dynamic construction of the update expression
        update_expression = "SET "
        expression_attribute_values = {}
        for i, (field, value) in enumerate(fields_to_update.items()):
            update_expression += f"{field} = :{field}"
            if i < len(fields_to_update) - 1:
                update_expression += ", "
            expression_attribute_values[f":{field}"] = {"S": value}
       
        # DynamoDB update
        print(f"tabela dynamo = {dynamo_table_name}, database = {database}, table_name = {table_name}, update_expressiona = {update_expression}, update_atributes = {expression_attribute_values}")
        dynamodb_client.update_item(
            TableName=dynamo_table_name,
             Key={
            'pk': {'S': pk},  # Partition key
            'sk': {'S': sk}  # Sort key
            },
            UpdateExpression= update_expression, 
            ExpressionAttributeValues = expression_attribute_values,
        )
        print(
            f"Updated last extract date on DynamoDB table for source {database} and table {table_name}"
        )
    except Exception as e:
        print(
            f"Error updating item in DynamoDB for database {database} and table {table_name}. Error message: {str(e)}"
        )
        raise Exception(
            f"Error updating item in DynamoDB table: {dynamo_table_name} for item with key {database} and {table_name}"
        ) from e

def get_secret(region_name, secret_name):
    """Função para obter as credenciais do AWS Secrets Manager

    Args:
        region_name (string): Região AWS da qual se deseja obter as credenciais
        secret_name (string): Nome do secret a ser obtido do AWS Secrets Manager

    Raises:
        e: Erro ao obter as credenciais do AWS Secrets Manager

    Returns:
        dict: Valores presentes no secret
    """

    session = boto3.session.Session()
    client = session.client(
        service_name='secretsmanager',
        region_name=region_name
    )

    try:
        get_secret_value_response = client.get_secret_value(
            SecretId=secret_name
        )
    except ClientError as e:
        raise e

    secret = get_secret_value_response['SecretString']

    return secret

# --------------------------------------------
# 1. Função que mapeia tipos e corrige binários
# --------------------------------------------
def prepare_for_athena_parquet(
    df: pd.DataFrame,
    col_types: dict,
    type_mapping: dict,
    sgbd: str
) -> Tuple[pd.DataFrame, dict]:
    """
    Corrige colunas binárias, aplica os mapeamentos de tipos específicos (MySQL, MSSQL, etc) → Athena,
    e retorna o DataFrame tratado + dicionário de tipos para uso no AWS Wrangler (dtype).
    """
    print(f"Preparando dataframe para Athena (parquet). SGBD: {sgbd}")
    df_corrigido = df.copy()
    dtype_dict = {}

    # Define tipos binários por SGBD
    binarios_por_sgbd = {
        "mysql": ['blob', 'binary', 'varbinary', 'tinyblob', 'mediumblob', 'longblob'],
        "mssql": ['varbinary'],
        "postgresql": ['bytea'],
        "oracle": ['blob', 'raw'],
        # Add here other RDBMS
    }
    tipos_binarios = binarios_por_sgbd.get(sgbd.lower(), [])

    for col in df_corrigido.columns:
        col_type = col_types.get(col, 'varchar').lower()
        athena_type = type_mapping.get(col, 'string')

        if col_type in tipos_binarios:
            df_corrigido[col] = df_corrigido[col].apply(
                lambda x: base64.b64encode(x).decode('utf-8') if isinstance(x, (bytes, bytearray)) else x
            )
            athena_type = 'string'

        dtype_dict[col] = athena_type

    return df_corrigido, dtype_dict


# --------------------------------------------
# 2. Função que extrai os tipos da tabela
# --------------------------------------------

# To make this works, please put the correct libraries in the layer folder. This functions requires pyodbc to work
def create_dtype_from_mssql(connection_parameters, table_name):

    logger.info(f"Tipagem de dados. Info: {table_name}")
    con = pyodbc.connect(**connection_parameters)
    schema, table = table_name.split('.')

    query_schema = f"""
        SELECT COLUMN_NAME, DATA_TYPE, NUMERIC_PRECISION, NUMERIC_SCALE
        FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_NAME = '{table}'
        AND TABLE_SCHEMA = '{schema}'
        UNION
        SELECT 'reference_date', 'datetime', NULL, NULL;
    """

    mssql_to_athena_dtype = {
        'smallint': 'smallint',
        'integer': 'int',
        'int': 'int',
        'bigint': 'bigint',
        'real': 'float',
        'double precision': 'float',
        'numeric': 'float',
        'decimal': 'float',
        'array': 'array',
        'character varying': 'string',
        'varchar': 'string',
        'nvarchar': 'string',
        'text': 'string',
        'character': 'char',
        'date': 'date',
        'time': 'time',
        'timestamp': 'timestamp',
        'datetime': 'timestamp',
        'datetime2': 'timestamp',
        'timestamp without time zone': 'timestamp',
        'timestamp with time zone': 'timestamp with time zone',
        'interval': 'interval',
        'boolean': 'boolean',
        'bytea': 'binary',
        'varbinary': 'binary',
        'json': 'string',
        'jsonb': 'string',
        'point': 'string',
        'polygon': 'string',
        'line': 'string',
        'circle': 'string',
        'uuid': 'string',
        'money': 'float',
        'bit': 'string',
        'uniqueidentifier': 'string'
    }

    df_schema = wr.sqlserver.read_sql_query(query_schema, con=con)
    con.close()

    tipos_mssql = {}
    tipos_athena = {}

    for _, row in df_schema.iterrows():
        col = row['COLUMN_NAME']
        dtype = row['DATA_TYPE'].lower()
        precision = row.get('NUMERIC_PRECISION')
        scale = row.get('NUMERIC_SCALE')

        # Exceção para decimal(32,0)
        if dtype == 'decimal' and precision == 32 and scale == 0:
            tipos_mssql[col] = 'decimal(32,0)'
            tipos_athena[col] = 'string'  # Converte decimal(32,0) para string em Athena
            print(f"Coluna {col} é decimal(32,0). Convertida para string.")
        else:
            tipos_mssql[col] = dtype
            tipos_athena[col] = mssql_to_athena_dtype.get(dtype, 'string')

    return tipos_mssql, tipos_athena




# --------------------------------------------
# 2. Função que extrai os tipos da tabela
# --------------------------------------------

def create_dtype_from_mysql(connection_parameters, table_name):

    logger.info(f"Tipagem de dados. Info: {table_name}")
    conn = pymysql.connect(**connection_parameters)
    print("Conexão com banco realizada com sucesso - create_dtype_from_mysql")
    print(f"Buscando tipos de dado da tabela {table_name}")
    schema, table = table_name.split('.') if '.' in table_name else (connection_parameters['database'], table_name)

    query_schema = f"""
        SELECT COLUMN_NAME, DATA_TYPE, NUMERIC_PRECISION, NUMERIC_SCALE
        FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_NAME = '{table}'
        AND TABLE_SCHEMA = '{schema}';
    """
    print(query_schema)
    mysql_to_athena_dtype = {
        'tinyint': 'tinyint',
        'smallint': 'smallint',
        'mediumint': 'int',
        'int': 'int',
        'integer': 'int',
        'bigint': 'bigint',
        'float': 'float',
        'double': 'double',
        'decimal': 'float',
        'numeric': 'float',
        'char': 'string',
        'varchar': 'string',
        'text': 'string',
        'tinytext': 'string',
        'mediumtext': 'string',
        'longtext': 'string',
        'date': 'date',
        'datetime': 'timestamp',
        'timestamp': 'timestamp',
        'time': 'time',
        'year': 'int',
        'blob': 'binary',
        'tinyblob': 'binary',
        'mediumblob': 'binary',
        'longblob': 'binary',
        'binary': 'binary',
        'varbinary': 'binary',
        'bit': 'string',
        'json': 'string'
    }

    df_schema = wr.mysql.read_sql_query(sql=query_schema, con=conn) 
    conn.close()

    tipos_mysql = {}
    tipos_athena = {}

    for _, row in df_schema.iterrows():
        col = row['COLUMN_NAME']
        dtype = row['DATA_TYPE'].lower()
        precision = row.get('NUMERIC_PRECISION')
        scale = row.get('NUMERIC_SCALE')

        # Exceção para decimal(32,0)
        if dtype == 'decimal' and precision == 32 and scale == 0:
            tipos_mysql[col] = 'decimal(32,0)'
            tipos_athena[col] = 'string'
            print(f"Coluna {col} é decimal(32,0). Convertida para string.")
        else:
            tipos_mysql[col] = dtype
            tipos_athena[col] = mysql_to_athena_dtype.get(dtype, 'string')
    return tipos_mysql, tipos_athena




# --------------------------------------------
# 3. Função final para exportar
# --------------------------------------------


def write_data_to_s3(df, path, dtype, erro_path=None):
    """Função para escrita de dados no s3 forçando a tipagem de dados de acordo
    com a fonte de dados mysql

    Args:
        df (_type_): Data frame com os dados processados para serem escritos no s3
        path (string): URI do s3 com caminho onde devem ser escritos os dados
        dtype (_type_): Dicionário com mapeamento de coluna e tipagem que deve ser escrita
    """
    if df.empty:
        logger.info(f"Dataframe vazio, nenhuma escrita realizada para path: {path}")
        return

    try:
        print("Iniciando escrita no Data Lake")
        wr.s3.to_parquet(
            df=df,
            path=path,
            dataset=True,
            compression='snappy',
            dtype=dtype  # <- 100% compatível agora
        )
        return path

    except Exception as e:
        logger.error(f"Erro ao salvar com dtype fornecido. Tentando com dtype convertido para string. Erro: {e}")
 
        df = df.astype(str)
        wr.s3.to_parquet(
            df=df,
            path=erro_path,
            dataset=True,
            mode='append'
        )
        return erro_path
