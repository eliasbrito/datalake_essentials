import json
import boto3
import psycopg2
from os import environ
from botocore.exceptions import ClientError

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
        get_secret_value_response = client.get_secret_value(SecretId=secret_name)
    except ClientError as e:
        raise e

    secret = json.loads(get_secret_value_response.get('SecretString', {}))
    return secret

def get_endpoint_without_port(s):
    return s.split(':')[0]

def handler(event, context):

    region = environ.get('REGION')
    rds_secrets = environ.get('RDS_SECRETS')
    host = get_endpoint_without_port(environ.get('HOST'))
    # abaixo era o original, onde o endpoint vinha com a porta. 
    # a função acima está sendo usada, pois ao tentarmos dar nossos pulos para não usar natgateway 
    # encontramos o problema de timeout e falta de resolução do dns com a porta
    # host = environ.get('HOST')


    secret = get_secret(region, rds_secrets)
    
    connection = None  # Inicializando a variável connection
    
    try:
        print("Iniciou o try")
        print(f"Host: {host}")
   
        # Conectar ao banco de dados RDS PostgreSQL
        connection = psycopg2.connect(
            host=host,
            user=secret.get('username'),
            password=secret.get('password'),
            dbname="postgres", 
            connect_timeout=10
        )
        print("conectou")
        connection.autocommit = True
        print("aceitou o autocimmit")
        with connection.cursor() as cursor:
            # Comando SQL para criar o banco de dados
            sql = "CREATE DATABASE airflow_db;"
            cursor.execute(sql)
            print("BANCO DE DADOS CRIADO COM SUCESSO")

        return {
            'statusCode': 200,
            'body': 'Database created or already exists'
        }

    except Exception as e:
        print("ERRO:", e)
        return {
            'statusCode': 500,
            'body': f"Error: {str(e)}"
        }

    finally:
        if connection:
            connection.close()
