# BIBLIOTECAS PADRÃO
import logging

# BIBLIOTECAS DE TERCEIROS
import boto3

from datetime import datetime, timedelta

# Basic logging configuration
logger = logging.getLogger()
logger.setLevel(logging.INFO)

"""
    Função para converter o "extraction_period" para um objeto timedelta. 
    O objetivo é testar se, de acordo com a periodicidade de extração configurada na tabela, realmente
    devemos executar a extração 
"""
def convert_to_timedelta(extraction_period):
    if extraction_period == "30M":
        return timedelta(minutes=30)
    elif extraction_period == "1H":
        return timedelta(hours=1)
    elif extraction_period == "1D":
        return timedelta(days=1)
    elif extraction_period == "00:30":
        return timedelta(hours=0, minutes=30)
    elif extraction_period == "01:30":
        return timedelta(hours=1, minutes=30)
    elif extraction_period == "24:00":
        return timedelta(days=1)
    else:
        return timedelta(0)  # Valor padrão, caso o "extraction_period" seja inválido



def query_dynamodb_table(dynamodb_client: boto3.client, table_name: str) -> list:
    """
    Performs a query operation on a DynamoDB table and converts the result into a list of readable dictionaries.

    Args:
        dynamodb_client (boto3.client): A DynamoDB client.
        table_name (str): The name of the DynamoDB table to scan.

    Returns:
        list: A list of dictionaries containing the scan results, with readable values.
    """
    response = dynamodb_client.query(
        TableName=table_name,
        KeyConditionExpression='pk = :pk_val',
        ExpressionAttributeValues={
            ':pk_val': {'S': 'parameters#dl'}
        }
    )
    items = response.get("Items", [])

    # Convert to readable dictionaries
    parsed_items = [
        {key: list(value.values())[0] for key, value in item.items()} for item in items
    ]

    logger.info(
        "Ingestion parameterization data collected from DynamoDB table %s", table_name
    )
    return parsed_items
