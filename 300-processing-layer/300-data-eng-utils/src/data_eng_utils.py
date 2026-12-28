"""
Biblioteca Utilitária Padrão para Engenharia de Dados (AWS Glue & AWS Lambda).

Diretrizes de Design:
1. Zero dependências pesadas no escopo global (apenas biblioteca padrão e boto3).
2. Imports tardios (Lazy Imports) para bibliotecas específicas (pandas, awswrangler, drivers JDBC/ODBC).
3. Compatibilidade de Fuso Horário nativa via `zoneinfo` (Python 3.9+), eliminando a necessidade do `pytz`.
"""

import base64
import json
import logging
import re
from datetime import datetime, timedelta
from typing import Any, Dict, List, Optional, Tuple, Union
from zoneinfo import ZoneInfo

import boto3
from boto3.dynamodb.types import TypeDeserializer, TypeSerializer
from botocore.exceptions import ClientError

# Configuração centralizada de Logs (compatível com CloudWatch no Glue e Lambda)
logger = logging.getLogger("DataEngUtils")
if not logger.handlers:
    handler = logging.StreamHandler()
    formatter = logging.Formatter("%(asctime)s - %(name)s - %(levelname)s - %(message)s")
    handler.setFormatter(formatter)
    logger.addHandler(handler)
    logger.propagate = False
logger.setLevel(logging.INFO)

TZ_SP = ZoneInfo("America/Sao_Paulo")


# ==============================================================================
# 1. UTILITÁRIOS DE NOMENCLATURA E STRINGS (100% Biblioteca Padrão)
# ==============================================================================

def camel_to_snake(name: str) -> str:
    """
    Converte strings em CamelCase ou PascalCase para snake_case.
    Trata siglas corretamente (ex: 'ClienteID' -> 'cliente_id', 'ClienteProduto' -> 'cliente_produto').
    
    Requisitos: Nenhum (Biblioteca padrão `re`).
    """
    if not name:
        return ""
    s1 = re.sub(r"(.)([A-Z][a-z]+)", r"\1_\2", name.strip())
    s2 = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", s1)
    # Remove caracteres especiais e espaços duplicados
    s3 = re.sub(r"[^a-zA-Z0-9_]", "_", s2)
    return re.sub(r"_+", "_", s3).lower().strip("_")


def standardize_columns(columns: List[str]) -> Dict[str, str]:
    """
    Gera um dicionário de mapeamento {nome_original: nome_snake_case} para renomear
    colunas em DataFrames (Pandas ou PySpark).
    """
    return {col: camel_to_snake(col) for col in columns}


# ==============================================================================
# 2. MANIPULAÇÃO DE DATAS E JANELAS DE CARGA (100% Biblioteca Padrão)
# ==============================================================================

def get_now_brt() -> datetime:
    """Retorna o datetime atual no fuso horário de São Paulo sem depender de `pytz`."""
    return datetime.now(TZ_SP)


def parse_date(date_str: str) -> datetime:
    """
    Converte strings de data nos formatos mais comuns para objeto datetime.
    """
    formats = (
        "%Y-%m-%d %H:%M:%S.%f",
        "%Y-%m-%d %H:%M:%S",
        "%Y-%m-%dT%H:%M:%S",
        "%Y-%m-%dT%H:%M:%SZ",
        "%Y-%m-%d",
        "%d/%m/%Y %H:%M:%S",
        "%d/%m/%Y",
    )
    clean_str = date_str.strip()
    for fmt in formats:
        try:
            return datetime.strptime(clean_str, fmt)
        except ValueError:
            continue
    raise ValueError(f"Formato de data não suportado: '{date_str}'")


def get_time_path(reference_dt: Optional[datetime] = None) -> str:
    """
    Retorna janela de tempo arredondada para blocos de 30 minutos ('HH00' ou 'HH30')
    para particionamento de caminhos no S3.
    """
    now = reference_dt or get_now_brt()
    minute_block = "00" if now.minute < 30 else "30"
    return f"{now.strftime('%H')}{minute_block}"


def calculate_load_period(
    last_extraction_date: str,
    lookback_days: int = 0,
    date_format: str = "%Y-%m-%d %H:%M:%S"
) -> Tuple[str, str]:
    """
    Calcula a janela de extração incremental (dtini, dtfim) com suporte a janela de retrocesso
    (lookback) para reprocessamento de dados tardios, sem depender de `pandas.DateOffset`.

    Args:
        last_extraction_date: Data da última extração bem-sucedida.
        lookback_days: Dias a retroceder a partir da última extração (ex: 60 para ~2 meses).
        date_format: Formato de saída das strings.
    """
    exec_date_time = get_now_brt()
    dt_ini = parse_date(last_extraction_date)

    if lookback_days > 0:
        dt_ini = dt_ini - timedelta(days=lookback_days)

    str_ini = dt_ini.strftime(date_format)
    str_fim = exec_date_time.strftime(date_format)

    logger.info(f"Janela calculada -> dtini: {str_ini} | dtfim: {str_fim} (lookback: {lookback_days}d)")
    return str_ini, str_fim


# ==============================================================================
# 3. AWS SECRETS MANAGER & DYNAMODB METADATA (Nativo no Glue e Lambda via boto3)
# ==============================================================================

def get_secret(secret_name: str, region_name: str = "us-east-1") -> Dict[str, Any]:
    """
    Busca credenciais no AWS Secrets Manager e já faz o parse de JSON se aplicável.
    """
    client = boto3.client("secretsmanager", region_name=region_name)
    try:
        response = client.get_secret_value(SecretId=secret_name)
        secret_str = response.get("SecretString", "")
        try:
            return json.loads(secret_str)
        except json.JSONDecodeError:
            return {"raw_secret": secret_str}
    except ClientError as e:
        logger.error(f"Falha ao recuperar secret '{secret_name}': {e}")
        raise


def query_dynamodb_metadata(
    table_name: str,
    process_layer: str,
    pk_value: str = "parameters#dl",
    dynamodb_client: Optional[Any] = None
) -> List[Dict[str, Any]]:
    """
    Consulta metadados de ingestão no DynamoDB com paginação automática e desserialização
    nativa (suporta Strings, Números, Listas, Mapas e Booleanos via TypeDeserializer).
    """
    client = dynamodb_client or boto3.client("dynamodb")
    deserializer = TypeDeserializer()

    key_condition = "pk = :pk_val"
    expression_values: Dict[str, Any] = {
        ":pk_val": {"S": pk_value},
        ":process_val": {"S": process_layer},
    }

    if process_layer == "processing":
        filter_expression = "contains(#proc, :process_val) AND file_path <> :none_val"
        expression_values[":none_val"] = {"S": "None"}
    else:
        filter_expression = "contains(#proc, :process_val)"

    items = []
    paginator = client.get_paginator("query")
    page_iterator = paginator.paginate(
        TableName=table_name,
        KeyConditionExpression=key_condition,
        FilterExpression=filter_expression,
        ExpressionAttributeNames={"#proc": "process"},  # Evita conflito com palavra reservada
        ExpressionAttributeValues=expression_values,
    )

    for page in page_iterator:
        for raw_item in page.get("Items", []):
            parsed_item = {k: deserializer.deserialize(v) for k, v in raw_item.items()}
            items.append(parsed_item)

    logger.info(f"Coletados {len(items)} itens de metadados da tabela '{table_name}' (layer: {process_layer}).")
    return items


def update_dynamodb_metadata(
    table_name: str,
    pk: str,
    sk: str,
    updates: Dict[str, Any],
    dynamodb_client: Optional[Any] = None
) -> None:
    """
    Atualiza dinamicamente qualquer conjunto de atributos de um item no DynamoDB.
    Utiliza ExpressionAttributeNames para evitar erros com palavras reservadas (ex: status, date).
    """
    client = dynamodb_client or boto3.client("dynamodb")
    serializer = TypeSerializer()

    set_clauses = []
    expr_attr_names = {}
    expr_attr_values = {}

    for idx, (field, value) in enumerate(updates.items()):
        name_placeholder = f"#attr_{idx}"
        val_placeholder = f":val_{idx}"
        set_clauses.append(f"{name_placeholder} = {val_placeholder}")
        expr_attr_names[name_placeholder] = field
        expr_attr_values[val_placeholder] = serializer.serialize(value)

    update_expression = "SET " + ", ".join(set_clauses)

    try:
        client.update_item(
            TableName=table_name,
            Key={"pk": {"S": pk}, "sk": {"S": sk}},
            UpdateExpression=update_expression,
            ExpressionAttributeNames=expr_attr_names,
            ExpressionAttributeValues=expr_attr_values,
        )
        logger.info(f"Metadados atualizados em '{table_name}' para PK='{pk}', SK='{sk}'.")
    except ClientError as e:
        logger.error(f"Erro ao atualizar DynamoDB ({table_name} | {pk} / {sk}): {e}")
        raise


# ==============================================================================
# 4. CONEXÃO UNIVERSAL COM BANCOS DE DADOS (Oracle, SQL Server, MySQL, Postgres)
# ==============================================================================

def get_db_connection(
    db_type: str,
    host: str,
    port: Union[int, str],
    database: str,
    user: str,
    password: str,
    **kwargs
) -> Any:
    """
    Estabelece conexão DB-API 2.0 (compatível com `pd.read_sql` e cursores padrão)
    para Oracle, SQL Server, MySQL e PostgreSQL utilizando drivers preferencialmente
    Pure-Python (sem necessidade de compilação C ou bibliotecas de SO complexas).

    Args:
        db_type: 'oracle', 'mssql' (ou 'sqlserver'), 'mysql', 'postgres' (ou 'postgresql').
        host, port, database, user, password: Credenciais de acesso.
        **kwargs: Parâmetros extras específicos do driver (ex: `service_name` para Oracle).

    ---------------------------------------------------------------------------
    REQUISITOS DE AMBIENTE (Instalar apenas o driver do banco que for utilizar):
    - PostgreSQL : `pip install pg8000` (100% Pure Python - ideal para Lambda/Glue)
                   ou `psycopg2-binary`.
    - MySQL      : `pip install pymysql` (100% Pure Python - ideal para Lambda/Glue).
    - Oracle     : `pip install oracledb` (Modo Thin é 100% Pure Python, dispensa
                   Oracle Instant Client!).
    - SQL Server : `pip install pymssql` ou `pyodbc` (Requer unixODBC no Linux/Lambda;
                   no AWS Glue Python Shell/Spark já vem pré-instalado).
    ---------------------------------------------------------------------------
    """
    engine = db_type.strip().lower()
    port = int(port)

    # 1. POSTGRESQL
    if engine in ("postgres", "postgresql"):
        try:
            import pg8000.dbapi
            logger.info(f"Conectando ao PostgreSQL ({host}:{port}/{database}) via pg8000...")
            return pg8000.dbapi.connect(
                host=host, port=port, database=database, user=user, password=password, **kwargs
            )
        except ImportError:
            try:
                import psycopg2
                logger.info(f"Conectando ao PostgreSQL ({host}:{port}/{database}) via psycopg2...")
                return psycopg2.connect(
                    host=host, port=port, dbname=database, user=user, password=password, **kwargs
                )
            except ImportError as exc:
                raise ImportError(
                    "Driver PostgreSQL não encontrado. Adicione 'pg8000' (recomendado/leve) "
                    "ou 'psycopg2-binary' ao seu Lambda Layer ou --additional-python-modules do Glue."
                ) from exc

    # 2. MYSQL / MARIADB
    elif engine in ("mysql", "mariadb"):
        try:
            import pymysql
            logger.info(f"Conectando ao MySQL ({host}:{port}/{database}) via pymysql...")
            return pymysql.connect(
                host=host, port=port, database=database, user=user, password=password, **kwargs
            )
        except ImportError as exc:
            raise ImportError(
                "Driver MySQL não encontrado. Adicione 'pymysql' (Pure Python) "
                "ao seu Lambda Layer ou --additional-python-modules do Glue."
            ) from exc

    # 3. ORACLE
    elif engine == "oracle":
        try:
            import oracledb
            # Modo Thin não exige Oracle Instant Client instalado no SO
            service_name = kwargs.pop("service_name", database)
            dsn = f"{host}:{port}/{service_name}"
            logger.info(f"Conectando ao Oracle ({dsn}) via python-oracledb (Thin Mode)...")
            return oracledb.connect(user=user, password=password, dsn=dsn, **kwargs)
        except ImportError as exc:
            raise ImportError(
                "Driver Oracle não encontrado. Adicione 'oracledb' (Pure Python Thin Mode) "
                "ao seu Lambda Layer ou --additional-python-modules do Glue."
            ) from exc

    # 4. SQL SERVER
    elif engine in ("mssql", "sqlserver", "sql_server"):
        try:
            import pymssql
            logger.info(f"Conectando ao SQL Server ({host}:{port}/{database}) via pymssql...")
            return pymssql.connect(
                server=host, port=str(port), database=database, user=user, password=password, **kwargs
            )
        except ImportError:
            try:
                import pyodbc
                driver = kwargs.pop("driver", "{ODBC Driver 17 for SQL Server}")
                conn_str = (
                    f"DRIVER={driver};SERVER={host},{port};DATABASE={database};"
                    f"UID={user};PWD={password}"
                )
                logger.info(f"Conectando ao SQL Server ({host}:{port}/{database}) via pyodbc...")
                return pyodbc.connect(conn_str, **kwargs)
            except ImportError as exc:
                raise ImportError(
                    "Driver SQL Server não encontrado. Adicione 'pymssql' ou 'pyodbc' "
                    "(com unixODBC configurado no Layer) ao ambiente."
                ) from exc

    else:
        raise ValueError(
            f"SGBD '{db_type}' não suportado. Opções válidas: 'oracle', 'mssql', 'mysql', 'postgres'."
        )


# ==============================================================================
# 5. TIPAGEM E ESCRITA NO S3 (PANDAS / AWS WRANGLER)
# ==============================================================================

MSSQL_TO_ATHENA_MAP = {
    "smallint": "smallint",
    "integer": "int",
    "int": "int",
    "bigint": "bigint",
    "real": "float",
    "double precision": "float",
    "numeric": "double",
    "decimal": "double",
    "character varying": "string",
    "varchar": "string",
    "nvarchar": "string",
    "text": "string",
    "character": "char",
    "date": "date",
    "time": "time",
    "timestamp": "timestamp",
    "datetime": "timestamp",
    "datetime2": "timestamp",
    "timestamp without time zone": "timestamp",
    "timestamp with time zone": "timestamp with time zone",
    "boolean": "boolean",
    "bit": "boolean",
    "bytea": "binary",
    "varbinary": "string",  # Convertido para Base64 antes da escrita
    "json": "string",
    "jsonb": "string",
    "uuid": "string",
    "uniqueidentifier": "string",
    "money": "double",
}


def prepare_dataframe_for_athena(
    df: Any,
    source_col_types: Dict[str, str],
    type_mapping: Optional[Dict[str, str]] = None
) -> Tuple[Any, Dict[str, str]]:
    """
    Prepara um DataFrame Pandas para escrita Parquet compatível com AWS Athena,
    convertendo campos binários (`varbinary`/`bytea`) para Base64 e gerando o
    dicionário `dtype` para o `awswrangler`.

    Requisitos: `pandas` instalado no ambiente.
    """
    mapping = type_mapping or MSSQL_TO_ATHENA_MAP
    df_clean = df.copy()
    athena_dtypes = {}

    for col in df_clean.columns:
        raw_type = source_col_types.get(col, "varchar").lower()
        target_type = mapping.get(raw_type, "string")

        if raw_type in ("varbinary", "bytea"):
            df_clean[col] = df_clean[col].apply(
                lambda x: base64.b64encode(x).decode("utf-8")
                if isinstance(x, (bytes, bytearray, memoryview))
                else x
            )
            target_type = "string"

        athena_dtypes[col] = target_type

    return df_clean, athena_dtypes


def write_parquet_to_s3(
    df: Any,
    path: str,
    dtype: Optional[Dict[str, str]] = None,
    error_path: Optional[str] = None,
    mode: str = "append"
) -> Optional[str]:
    """
    Grava DataFrame Pandas em formato Parquet no S3 via `awswrangler`.
    Possui fallback automático: se falhar por conflito de schema/tipagem, converte
    todas as colunas para `string` e salva na quarentena (`error_path`).

    Requisitos:
    - `awswrangler` e `pandas` instalados.
    - No Lambda: Utilizar a Layer gerenciada oficial da AWS (`AWSSDKPandas-Python311` ou similar).
    - No Glue: Adicionar `awswrangler` em `--additional-python-modules` (ou usar Glue 4.0+).
    """
    try:
        import awswrangler as wr
    except ImportError as exc:
        raise ImportError(
            "A biblioteca 'awswrangler' é necessária para esta função. "
            "No Lambda, adicione a AWS Managed Layer 'AWSSDKPandas'. "
            "No Glue, adicione 'awswrangler' nos Job Parameters (--additional-python-modules)."
        ) from exc

    if df.empty:
        logger.info(f"DataFrame vazio. Nenhuma escrita realizada em: {path}")
        return None

    try:
        wr.s3.to_parquet(
            df=df,
            path=path,
            dataset=True,
            compression="snappy",
            mode=mode,
            dtype=dtype,
        )
        logger.info(f"Dados gravados com sucesso em: {path} ({len(df)} linhas).")
        return path

    except Exception as e:
        logger.error(f"Falha na escrita tipada em '{path}'. Erro: {e}")
        if not error_path:
            raise

        logger.warning(f"Acionando fallback: convertendo colunas para string e salvando em '{error_path}'.")
        df_fallback = df.astype(str)
        wr.s3.to_parquet(
            df=df_fallback,
            path=error_path,
            dataset=True,
            compression="snappy",
            mode="append",
        )
        return error_path