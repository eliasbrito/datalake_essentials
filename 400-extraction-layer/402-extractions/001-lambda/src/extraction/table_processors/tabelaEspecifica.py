# BIBLIOTECAS PADRÃO
import functions_helps as func_help
import sys
import os

# Adiciona o diretório pai ao sys.path
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def query_builder(column_insert,column_update,dtini,dtfim):
    print("Montando a query da tabela xpto...")
    if column_update:
        query = f"""
                    SELECT 
                       
                    FROM 
                        
                    WHERE 
                        ({column_insert} > '{dtini}'
                    AND {column_insert} <= '{dtfim}')
                    OR 
                        ({column_update} > '{dtini}'
                    AND {column_update} <= '{dtfim}')
                    
                """
    else:
        query = f"""
                    SELECT 
                        {column_insert} AS reference_date
                    FROM 
                        
                    WHERE 
                        {column_insert} > '{dtini}'
                    AND {column_insert} <= '{dtfim}'
                    
                """
    return query

def create_specifc_dtype(connection_parameters):
    """ 
        Crie aqui o dicionario de tipos de dados contendo todas as colunas
        das tabelas envolvidas na query específica para não receber erro de
        que alguma coluna não existe.
    """
    return tipos_mysql, tipos_athena