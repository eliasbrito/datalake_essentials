import datetime
import json
import logging
import sys
import boto3
import requests
from requests.adapters import HTTPAdapter
from requests.auth import HTTPBasicAuth
from urllib3.util.retry import Retry
from awsglue.utils import getResolvedOptions

# Importa a biblioteca da camada 300-data-eng-utils)
import data_eng_utils

# Configura os logs para o CloudWatch do Glue
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
)
logger = logging.getLogger("api-connector-glue")


def obter_parametros():
    """
    Lê os parâmetros enviados pelo AWS Glue Job na execução.
    Aceita tanto o formato '--chave=valor' quanto '--chave valor' (padrão do AWS CLI).
    """
    args_obrigatorios = ["raw_bucket_name", "environment"]
    parametros = getResolvedOptions(sys.argv, args_obrigatorios)

    extras = {}
    i = 1
    while i < len(sys.argv):
        arg = sys.argv[i]
        if arg.startswith("--"):
            if "=" in arg:
                chave, valor = arg[2:].split("=", 1)
                extras[chave] = valor
            elif i + 1 < len(sys.argv) and not sys.argv[i + 1].startswith("--"):
                chave = arg[2:]
                extras[chave] = sys.argv[i + 1]
                i += 1
        i += 1

    # Configurações gerais da API
    parametros["api_url"] = extras.get("api_url", "https://jsonplaceholder.typicode.com/posts")
    parametros["output_prefix"] = extras.get("output_prefix", "api_connector/ExemploPosts")
    parametros["timeout_seconds"] = int(extras.get("timeout_seconds", "30"))
    parametros["region_name"] = extras.get("region_name", "us-east-1")

    # Pilar 1: Autenticação Segura (Secrets Manager)
    parametros["secret_name"] = extras.get("secret_name", "")
    parametros["auth_type"] = extras.get("auth_type", "none").lower()  # none | bearer | api_key | basic
    parametros["auth_header_name"] = extras.get("auth_header_name", "Authorization")
    parametros["secret_key_field"] = extras.get("secret_key_field", "api_key")

    # Pilar 2: Resiliência (Retentativas Automáticas)
    parametros["max_retries"] = int(extras.get("max_retries", "3"))
    parametros["backoff_factor"] = float(extras.get("backoff_factor", "1.5"))

    # Pilar 3: Paginação Automática
    parametros["pagination_type"] = extras.get("pagination_type", "none").lower()  # none | page_number | next_url
    parametros["page_param"] = extras.get("page_param", "page")
    parametros["limit_param"] = extras.get("limit_param", "limit")
    parametros["page_size"] = int(extras.get("page_size", "100"))
    parametros["max_pages"] = int(extras.get("max_pages", "10"))
    parametros["data_field"] = extras.get("data_field", "")
    parametros["next_url_field"] = extras.get("next_url_field", "next")

    return parametros


def criar_sessao_resiliente(max_retries: int, backoff_factor: float) -> requests.Session:
    """
    PILAR 2 (RESILIÊNCIA): Cria uma conexão HTTP inteligente que tenta novamente
    sozinha caso a API retorne erros temporários (429, 500, 502, 503, 504).
    """
    regra_retentativa = Retry(
        total=max_retries,
        backoff_factor=backoff_factor,
        status_forcelist=[429, 500, 502, 503, 504],
        allowed_methods=["GET"],
        raise_on_status=False,
    )
    adaptador = HTTPAdapter(max_retries=regra_retentativa)

    sessao = requests.Session()
    sessao.mount("https://", adaptador)
    sessao.mount("http://", adaptador)
    return sessao


def montar_autenticacao(
    secret_name: str,
    auth_type: str,
    auth_header_name: str,
    secret_key_field: str,
    region_name: str,
):
    """
    PILAR 1 (AUTENTICAÇÃO SEGURA): Busca credenciais no AWS Secrets Manager via
    data_eng_utils.get_secret() e prepara o cabeçalho ou usuário/senha sem expor segredos.
    """
    if not secret_name or auth_type == "none":
        logger.info("Modo público selecionado (sem autenticação).")
        return {}, None

    logger.info("Buscando credenciais no cofre Secrets Manager: '%s' (tipo: %s)", secret_name, auth_type)
    segredo = data_eng_utils.get_secret(secret_name, region_name=region_name)

    if auth_type == "bearer":
        token = segredo.get(secret_key_field) or segredo.get("token") or segredo.get("raw_secret")
        if not token:
            raise ValueError(f"Token não encontrado no secret '{secret_name}'.")
        return {auth_header_name: f"Bearer {token}"}, None

    if auth_type == "api_key":
        chave = segredo.get(secret_key_field) or segredo.get("api_key") or segredo.get("raw_secret")
        if not chave:
            raise ValueError(f"API Key não encontrada no secret '{secret_name}'.")
        return {auth_header_name: chave}, None

    if auth_type == "basic":
        usuario = segredo.get("username") or segredo.get("user")
        senha = segredo.get("password")
        if not usuario or not senha:
            raise ValueError(f"Usuário ou senha não encontrados no secret '{secret_name}'.")
        return {}, HTTPBasicAuth(usuario, senha)

    raise ValueError(f"Tipo de autenticação não suportado: '{auth_type}'. Use: none, bearer, api_key ou basic.")


def extrair_itens_resposta(corpo, data_field: str):
    """
    Auxiliar que extrai a lista de registros da resposta JSON.
    Se 'data_field' for informado (ex: 'results'), entra nesse campo; senão usa a resposta direta.
    """
    if data_field and isinstance(corpo, dict):
        return corpo.get(data_field, [])
    return corpo


def buscar_dados_api(sessao: requests.Session, params: dict, headers: dict, auth):
    """
    PILAR 3 (PAGINAÇÃO AUTOMÁTICA): Consulta a API respeitando o tipo de paginação
    configurado ('none', 'page_number' ou 'next_url') e o freio de segurança 'max_pages'.
    """
    url_base = params["api_url"]
    timeout = params["timeout_seconds"]
    tipo_paginacao = params["pagination_type"]
    max_pages = params["max_pages"]
    data_field = params["data_field"]

    # Caso 1: Sem paginação (busca única simples)
    if tipo_paginacao == "none":
        logger.info("Consultando API (sem paginação): %s", url_base)
        resposta = sessao.get(url_base, headers=headers, auth=auth, timeout=timeout)
        resposta.raise_for_status()
        dados = extrair_itens_resposta(resposta.json(), data_field)
        return dados, 1

    todos_registros = []
    paginas_lidas = 0

    # Caso 2: Paginação por número de página (?page=1&limit=100)
    if tipo_paginacao == "page_number":
        page_param = params["page_param"]
        limit_param = params["limit_param"]
        page_size = params["page_size"]

        for pagina in range(1, max_pages + 1):
            query_params = {page_param: pagina, limit_param: page_size}
            logger.info("Buscando página %d/%d em %s (%s)", pagina, max_pages, url_base, query_params)

            resposta = sessao.get(url_base, headers=headers, auth=auth, params=query_params, timeout=timeout)
            resposta.raise_for_status()

            itens = extrair_itens_resposta(resposta.json(), data_field)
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
            resposta = sessao.get(url_atual, headers=headers, auth=auth, timeout=timeout)
            resposta.raise_for_status()

            corpo = resposta.json()
            itens = extrair_itens_resposta(corpo, data_field)
            if isinstance(itens, list):
                todos_registros.extend(itens)
            elif itens:
                todos_registros.append(itens)

            paginas_lidas += 1
            url_atual = corpo.get(next_url_field) if isinstance(corpo, dict) else None

        return todos_registros, paginas_lidas

    raise ValueError(f"Tipo de paginação não suportado: '{tipo_paginacao}'. Use: none, page_number ou next_url.")


def salvar_json_no_s3(params: dict, dados, paginas_lidas: int):
    """
    Empacota os dados recebidos com metadados (usando a biblioteca data_eng_utils)
    e salva como arquivo .json no bucket raw.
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

    logger.info("Salvando %d registros (%d páginas) em s3://%s/%s",
                payload["metadata"]["record_count"], paginas_lidas, params["raw_bucket_name"], chave_s3)

    s3_client.put_object(
        Bucket=params["raw_bucket_name"],
        Key=chave_s3,
        Body=conteudo_json,
        ContentType="application/json",
    )

    return f"s3://{params['raw_bucket_name']}/{chave_s3}"


def main():
    """
    Função principal que coordena os 3 pilares e salva o resultado no S3.
    """
    logger.info("Iniciando Conector Padrão de API v2 (Auth + Retry + Paginação)...")
    params = obter_parametros()

    sessao = criar_sessao_resiliente(
        max_retries=params["max_retries"],
        backoff_factor=params["backoff_factor"],
    )

    headers, auth = montar_autenticacao(
        secret_name=params["secret_name"],
        auth_type=params["auth_type"],
        auth_header_name=params["auth_header_name"],
        secret_key_field=params["secret_key_field"],
        region_name=params["region_name"],
    )

    dados, paginas_lidas = buscar_dados_api(
        sessao=sessao,
        params=params,
        headers=headers,
        auth=auth,
    )

    caminho_final = salvar_json_no_s3(
        params=params,
        dados=dados,
        paginas_lidas=paginas_lidas,
    )

    logger.info("Extração concluída com sucesso! Arquivo salvo em: %s", caminho_final)


if __name__ == "__main__":
    main()