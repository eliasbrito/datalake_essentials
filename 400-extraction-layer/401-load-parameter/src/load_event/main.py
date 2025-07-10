# BIBLIOTECAS PADRÃO
import logging
import os
# A layer do wrangler foi colocada aqui apenas para termos a biblioteca pytz
import pytz

# BIBLIOTECAS DE TERCEIROS
import boto3

# BIBLIOTECAS PRÓPRIAS
import functions as func

from datetime import datetime, timedelta

# Basic logging configuration
logger = logging.getLogger()
logger.setLevel(logging.INFO)

# Global variables
REGION_NAME = os.environ["REGION"]
DYNAMO_TABLE_NAME_CONFIG_INGESTION = os.environ["DYNAMO_TABLE_NAME_CONFIG_INGESTION"]

brt = pytz.timezone('America/Sao_Paulo')

def lambda_handler(event, context):
    # DynamoDB client
    dynamodb_client = boto3.client("dynamodb", region_name=REGION_NAME)
    # Listas para armazenar os itens filtrados
    ecs_items = []
    lambda_items = []

    # Scan all table
    items = func.query_dynamodb_table(
        dynamodb_client, DYNAMO_TABLE_NAME_CONFIG_INGESTION
    )
    
    ambev_processing = False
    
    # Processamento dos itens
    for item in items:
        last_execution_date = item.get("last_execution_date")
        extraction_period = item.get("extraction_period")
        force_run = item.get("force_run")

        
        print(f"last_execution_date  {last_execution_date}, extraction_period {extraction_period}, force_run {force_run}")
        
        if isinstance(item["column_updated"], list):
            item["column_updated"] = [
                col.get("S")
                for col in item["column_updated"]
                if isinstance(col, dict) and "S" in col
            ]
        
        # Verifica se o force_run é 'S', se sim, processa todos os itens independentemente
        if force_run == "S":
            lambda_items.append(item) if item["process_service"] == "lambda" else None
            if item["process_service"] == "ecs":
                ecs_items.append(item)
                ambev_processing = True
        else:
            # Calcula o intervalo entre a data atual e a última execução
            last_exec_time = datetime.strptime(last_execution_date, "%Y-%m-%d %H:%M:%S")
            now = datetime.now(brt)
            last_exec_time = brt.localize(last_exec_time)  # Localiza a data de última execução no fuso horário de Brasília
            time_diff = now - last_exec_time
            
            print(f"now {now}, last_exec_time {last_exec_time}, diff {time_diff}")
                
            # Converte o extraction_period para timedelta
            period = func.convert_to_timedelta(extraction_period)
            print("Current time (now):", now)
            print("Last execution time:", last_exec_time)

            print(f"time_diff: {time_diff}")
            print(f"timedelta(days=1): {timedelta(days=1)}")
            print(f"Comparison result: {time_diff >= timedelta(days=1)}")

            print(f"timediff {time_diff}, period {period}")    
            
            if time_diff >= timedelta(days=1) and item["process_service"] == "lambda":
                print("entrou no if")
                # Converte para ECS e adiciona apenas em ecs_items
                item["process_service"] = "ecs"
                ecs_items.append(item)
            elif time_diff < period:
                print("entrou no elif")
                # Adiciona conforme o tipo original (sem converter)
                if item["process_service"] == "lambda":
                    print("add no lambda_items")
                    lambda_items.append(item)
                elif item["process_service"] == "ecs":
                    ecs_items.append(item)
                    ambev_processing = True


    # Exibindo os itens filtrados
    print(f"ECS: {ecs_items}")
    print(f"Lambda: {lambda_items}")
    
    # Criando o evento para o processo de ingestão de dados
    ingestion_event = {
        "process_lambda": lambda_items,
        "process_ecs": ecs_items,
        "ambev_processing": ambev_processing
    }

    logger.info("Event for ingestion created based on Dynamodb parameters")
    return ingestion_event
