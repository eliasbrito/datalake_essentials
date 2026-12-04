import base64
import datetime
import json
import logging
import os
import time
import urllib.error
import urllib.parse
import urllib.request
import boto3

# Importa a biblioteca compartilhada (via Lambda Layer 300-data-eng-utils)
import data_eng_utils

# Configura os logs no CloudWatch do Lambda
logger = logging.getLogger("api-connector-lambda")
logger.setLevel(logging.INFO)


def obter_parametros(event: dict) -> dict:
    """
    Lê as configurações fixas do ambiente (injetadas pelo Terraform) e mistura
    com as instruções enviadas na hora de disparar o Lambda (event).
    """
    event = event or {}

    return {
        # Configurações fixas vindas das variáveis de ambiente do Lambda
        "raw_bucket_name": os.environ["DEST_BUCKET"],
        "environment": os.environ.get("ENVIRONMENT", "dev"),
        "region_name": os.environ.get("AWS_REGION", "us-east-1"),

        # Configurações gerais da API (podem ser trocadas a cada execução)
        "api_url": event.get("api_url", "https://jsonplaceholder.typicode.com/posts"),
        "output_prefix": event.get("output_prefix", "api_connector/ExemploPostsLambda"),
        "timeout_seconds": int(event.get("timeout_seconds", 30)),

        # Pilar 1: Autenticação Segura (Secrets Manager)
        "secret_name": event.get("secret_name", ""),
        "auth_type": str(event.get("auth_type", "none")).lower(),  # none | bearer | api_key | basic
        "auth_header_name": event.get("auth_header_name", "Authorization"),
        "secret_key_field": event.get("secret_key_field", "api_key"),

        # Pilar 2: Resiliência (Retentativas Automáticas)
        "max_retries": int(event.get("max_retries", 3)),
        "backoff_factor": float(event.get("backoff_factor", 1.5)),

        # Pilar 3: Paginação Automática
        "pagination_type": str(event.get("pagination_type", "none")).lower(),  # none | page_number | next_url
        "page_param": event.get("page_param", "page"),
        "limit_param": event.get("limit_param", "limit"),
        "page_size": int(event.get("page_size", 100)),
        "max_pages": int(event.get("max_pages", 10)),
        "data_field": event.get("data_field", ""),
        "next_url_field": event.get("next_url_field", "next"),
    }


def montar_cabecalhos_autenticacao(params: dict) -> dict:
    """
    PILAR 1 (AUTENTICAÇÃO SEGURA): Busca credenciais no AWS Secrets Manager via
    data_eng_utils.get_secret() e monta os cabeçalhos HTTP sem expor senhas.
    """
    headers = {
        "Accept": "application/json",
        "User-Agent": "DataLakeEssentials-LambdaConnector/2.0",
    }

    secret_name = params["secret_name"]
    auth_type = params["auth_type"]

    if not secret_name or auth_type == "none":
        logger.info("Modo público selecionado (sem autenticação).")
        return headers

    logger.info("Buscando credenciais no cofre Secrets Manager: '%s' (tipo: %s)", secret_name, auth_type)
    segredo = data_eng_utils.get_secret(secret_name, region_name=params["region_name"])

    if auth_type == "bearer":
        token = segredo.get(params["secret_key_field"]) or segredo.get("token") or segredo.get("raw_secret")
        if not token:
            raise ValueError(f"Token não encontrado no secret '{secret_name}'.")
        headers[params["auth_header_name"]] = f"Bearer {token}"
        return headers

    if auth_type == "api_key":
        chave = segredo.get(params["secret_key_field"]) or segredo.get("api_key") or segredo.get("raw_secret")
        if not chave:
            raise ValueError(f"API Key não encontrada no secret '{secret_name}'.")
        headers[params["auth_header_name"]] = chave
        return headers

    if auth_type == "basic":
        usuario = segredo.get("username") or segredo.get("user")
        senha = segredo.get("password")
        if not usuario or not senha:
            raise ValueError(f"Usuário ou senha não encontrados no secret '{secret_name}'.")
        credencial_codificada = base64.b64encode(f"{usuario}:{senha}".encode("utf-8")).decode("utf-8")
        headers["Authorization"] = f"Basic {credencial_codificada}"
        return headers

    raise ValueError(f"Tipo de autenticação não suportado: '{auth_type}'. Use: none, bearer, api_key ou basic.")


def fazer_requisicao_resiliente(url: str, headers: dict, timeout: int, max_retries: int, backoff_factor: float):
    """
    PILAR 2 (RESILIÊNCIA): Faz a chamada HTTP GET usando apenas a biblioteca nativa
    do Python. Se ocorrer erro temporário (429, 500, 502, 503, 504 ou falha de rede),
    aguarda um tempo crescente (backoff) e tenta novamente sozinho.
    """
    codigos_recuperaveis = {429, 500, 502, 503, 504}
    requisicao = urllib.request.Request(url, headers=headers, method="GET")

    for tentativa in range(max_retries + 1):
        try:
            with urllib.request.urlopen(requisicao, timeout=timeout) as resposta:
                conteudo = resposta.read().decode("utf-8")
                return json.loads(conteudo)

        except urllib.error.HTTPError as erro_http:
            if erro_http.code in codigos_recuperaveis and tentativa < max_retries:
                espera = backoff_factor * (2 ** tentativa)
                logger.warning(
                    "Erro temporário HTTP %d em %s. Tentativa %d/%d em %.1fs...",
                    erro_http.code, url, tentativa + 1, max_retries, espera
                )
                time.sleep(espera)
                continue
            raise

        except urllib.error.URLError as erro_rede:
            if tentativa < max_retries:
                espera = backoff_factor * (2 ** tentativa)
                logger.warning(
                    "Instabilidade de rede (%s). Tentativa %d/%d em %.1fs...",
                    erro_rede.reason, tentativa + 1, max_retries, espera
                )
                time.sleep(espera)
                continue
            raise


def adicionar_parametros_url(url_base: str, novos_params: dict) -> str:
    """
    Anexa parâmetros de página e limite (?page=1&limit=10) de forma segura na URL,
    mesmo que a URL original já tenha outros filtros.
    """
    partes = urllib.parse.urlparse(url_base)
    filtros_atuais = dict(urllib.parse.parse_qsl(partes.query))
    filtros_atuais.update({k: str(v) for k, v in novos_params.items()})
    nova_query = urllib.parse.urlencode(filtros_atuais)
    return urllib.parse.urlunparse(partes._replace(query=nova_query))


def extrair_itens_resposta(corpo, data_field: str):
    """
    Se 'data_field' for informado (ex: 'results'), entra nesse campo do JSON;
    caso contrário, usa a resposta direta da API.
    """
    if data_field and isinstance(corpo, dict):
        return corpo.get(data_field, [])
    return corpo


def buscar_dados_api(params: dict, headers: dict):
    """
    PILAR 3 (PAGINAÇÃO AUTOMÁTICA): Consulta a API no modo escolhido
    ('none', 'page_number' ou 'next_url'), sempre respeitando o freio 'max_pages'.
    """
    url_base = params["api_url"]
    timeout = params["timeout_seconds"]
    max_retries = params["max_retries"]
    backoff_factor = params["backoff_factor"]
    tipo_paginacao = params["pagination_type"]
    max_pages = params["max_pages"]
    data_field = params["data_field"]

    # Caso 1: Sem paginação (busca única simples)
    if tipo_paginacao == "none":
        logger.info("Consultando API (sem paginação): %s", url_base)
        corpo = fazer_requisicao_resiliente(url_base, headers, timeout, max_retries, backoff_factor)
        return extrair_itens_resposta(corpo, data_field), 1

    todos_registros = []
    paginas_lidas = 0

    # Caso 2: Paginação por número de página (?page=1&limit=100)
    if tipo_paginacao == "page_number":
        page_param = params["page_param"]
        limit_param = params["limit_param"]
        page_size = params["page_size"]

        for pagina in range(1, max_pages + 1):
            url_pagina = adicionar_parametros_url(url_base, {page_param: pagina, limit_param: page_size})
            logger.info("Buscando página %d/%d em: %s", pagina, max_pages, url_pagina)

            corpo = fazer_requisicao_resiliente(url_pagina, headers, timeout, max_retries, backoff_factor)
            itens = extrair_itens_resposta(corpo, data_field)

            if not itens:
                logger.info("Página %d veio vazia. Encerrando paginação.", pagina)
                break

            if isinstance(itens, list):
                todos_registros.extend(itens)
                paginas_lidas += 1
                if len(itens) < page_size:
                    logger.info("Última página alcançada (%d itens < limite %d).", len(itens), page_size)
                    break
            else:
                todos_registros.append(itens)
                paginas_lidas += 1
                break

        return todos_registros, paginas_lidas

    # Caso 3: Paginação seguindo o link da próxima página ('next')
    if tipo_paginacao == "next_url":
        next_url_field = params["next_url_field"]
        url_atual = url_base

        while url_atual and paginas_lidas < max_pages:
            logger.info("Buscando página %d/%d em: %s", paginas_lidas + 1, max_pages, url_atual)
            corpo = fazer_requisicao_resiliente(url_atual, headers, timeout, max_retries, backoff_factor)
            itens = extrair_itens_resposta(corpo, data_field)

            if isinstance(itens, list):
                todos_registros.extend(itens)
            elif itens:
                todos_registros.append(itens)

            paginas_lidas += 1
            url_atual = corpo.get(next_url_field) if isinstance(corpo, dict) else None

        return todos_registros, paginas_lidas

    raise ValueError(f"Tipo de paginação não suportado: '{tipo_paginacao}'. Use: none, page_number ou next_url.")


def salvar_json_no_s3(params: dict, dados, paginas_lidas: int) -> str:
    """
    Empacota os dados com carimbo de auditoria (usando data_eng_utils)
    e grava o arquivo .json no bucket raw.
    """
    s3_client = boto3.client("s3")
    agora_utc = datetime.datetime.now(datetime.timezone.utc)

    agora_brt = data_eng_utils.get_now_brt()
    bloco_horario = data_eng_utils.get_time_path(agora_brt)
    partes_prefixo = [
        data_eng_utils.camel_to_snake(p)
        for p in params["output_prefix"].strip("/").split("/")
    ]
    prefixo_padronizado = "/".join(partes_prefixo)

    data_pasta = agora_brt.strftime("%Y/%m/%d")
    carimbo_arquivo = agora_brt.strftime("%Y%m%dT%H%M%S")
    chave_s3 = (
        f"{prefixo_padronizado}/environment={params['environment']}/"
        f"{data_pasta}/{bloco_horario}/dados_{carimbo_arquivo}.json"
    )

    payload = {
        "metadata": {
            "engine": "aws-lambda",
            "collected_at_utc": agora_utc.isoformat(),
            "collected_at_brt": agora_brt.isoformat(),
            "time_window_brt": bloco_horario,
            "data_eng_utils_loaded": True,
            "environment": params["environment"],
            "source_url": params["api_url"],
            "auth_type": params["auth_type"],
            "pagination_type": params["pagination_type"],
            "pages_collected": paginas_lidas,
            "record_count": len(dados) if isinstance(dados, list) else 1,
        },
        "data": dados,
    }

    conteudo_json = json.dumps(payload, ensure_ascii=False, indent=2).encode("utf-8")

    logger.info(
        "Salvando %d registros (%d páginas) em s3://%s/%s",
        payload["metadata"]["record_count"], paginas_lidas, params["raw_bucket_name"], chave_s3
    )

    s3_client.put_object(
        Bucket=params["raw_bucket_name"],
        Key=chave_s3,
        Body=conteudo_json,
        ContentType="application/json",
    )

    return f"s3://{params['raw_bucket_name']}/{chave_s3}"


def handler(event, context):
    """
    Porta de entrada oficial da AWS Lambda (definida em main.tf como 'index.handler').
    Coordena todos os pilares e devolve um resumo limpo da execução.
    """
    logger.info("Iniciando Conector Padrão de API em AWS Lambda...")
    params = obter_parametros(event)

    headers = montar_cabecalhos_autenticacao(params)
    dados, paginas_lidas = buscar_dados_api(params, headers)
    caminho_final = salvar_json_no_s3(params, dados, paginas_lidas)

    total_registros = len(dados) if isinstance(dados, list) else 1
    logger.info("Extração via Lambda concluída com sucesso! Arquivo salvo em: %s", caminho_final)

    return {
        "statusCode": 200,
        "status": "SUCCEEDED",
        "s3_path": caminho_final,
        "pages_collected": paginas_lidas,
        "record_count": total_registros,
    }