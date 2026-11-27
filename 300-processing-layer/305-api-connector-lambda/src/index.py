import json
import logging
import os

logger = logging.getLogger()
logger.setLevel(logging.INFO)


def handler(event, context):
    """
    Rascunho temporário (placeholder) do Conector Padrão de API em AWS Lambda.
    Será substituído pelo código oficial de extração na próxima etapa.
    """
    ambiente = os.environ.get("ENVIRONMENT", "desconhecido")
    bucket_destino = os.environ.get("DEST_BUCKET", "nao-configurado")

    logger.info("Conector Padrão (Lambda) acionado no ambiente: %s", ambiente)
    logger.info("Bucket de destino configurado: %s", bucket_destino)

    return {
        "statusCode": 200,
        "body": json.dumps(
            {
                "mensagem": "Rascunho do Conector Padrão Lambda funcionando.",
                "ambiente": ambiente,
                "bucket_destino": bucket_destino,
            }
        ),
    }