################################################################################
# DATA SOURCES 
################################################################################

data "aws_caller_identity" "current" {}

################################################################################
# KMS - CHAVE MESTRA GLOBAL 
################################################################################

resource "aws_kms_key" "datalake_key" {
  description             = "Chave mestra de criptografia global do Data Lake"
  deletion_window_in_days = 30
  enable_key_rotation     = true

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EnableIAMUserPermissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }
        Action   = "kms:*"
        Resource = "*"
      }
    ]
  })
}

resource "aws_kms_alias" "datalake_key_alias" {
  name          = "alias/kms-${var.project_name}-${terraform.workspace}-foundation"
  target_key_id = aws_kms_key.datalake_key.key_id
}

################################################################################
# ECR - REPOSITÓRIO DE CONTAINERS (Cargas Massivas / Processamento Histórico)
################################################################################

resource "aws_ecr_repository" "historical_processing" {
  name                 = "ecr-${var.project_name}-${terraform.workspace}-historical"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }
}

################################################################################
# S3 - BUCKET DE AUDITORIA E LOGS (Compatível com S3 Server Access Logging)
################################################################################

resource "aws_s3_bucket" "infra_logs" {
  bucket        = "s3-${var.project_name}-${terraform.workspace}-logs-${data.aws_caller_identity.current.account_id}"
  force_destroy = false
}

# Regra AWS: S3 Server Access Logging exige criptografia AES256 (SSE-S3) no balde de destino
resource "aws_s3_bucket_server_side_encryption_configuration" "infra_logs" {
  bucket = aws_s3_bucket.infra_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Bloqueio absoluto de acesso público
resource "aws_s3_bucket_public_access_block" "infra_logs" {
  bucket                  = aws_s3_bucket.infra_logs.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Política de porta: autoriza apenas o serviço de logs da AWS desta própria conta a gravar aqui
resource "aws_s3_bucket_policy" "infra_logs_policy" {
  bucket = aws_s3_bucket.infra_logs.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3ServerAccessLogsPolicy"
        Effect = "Allow"
        Principal = {
          Service = "logging.s3.amazonaws.com"
        }
        Action   = "s3:PutObject"
        Resource = "${aws_s3_bucket.infra_logs.arn}/*"
        Condition = {
          StringEquals = {
            "aws:SourceAccount" = data.aws_caller_identity.current.account_id
          }
        }
      }
    ]
  })
}

# FinOps: limpa automaticamente logs de acesso com mais de 90 dias para evitar custo infinito
resource "aws_s3_bucket_lifecycle_configuration" "infra_logs_lifecycle" {
  bucket = aws_s3_bucket.infra_logs.id

  rule {
    id     = "expirar-logs-antigos"
    status = "Enabled"

    filter {}

    expiration {
      days = 90
    }
  }
}

################################################################################
# PARAMETER STORE OUTPUTS 
################################################################################

resource "aws_ssm_parameter" "kms_key_arn" {
  name      = "/${terraform.workspace}/foundation/kms/arn"
  type      = "String"
  overwrite = true
  value     = aws_kms_key.datalake_key.arn
}

resource "aws_ssm_parameter" "ecr_repository_url" {
  name      = "/${terraform.workspace}/foundation/ecr/url"
  type      = "String"
  overwrite = true
  value     = aws_ecr_repository.historical_processing.repository_url
}

resource "aws_ssm_parameter" "infra_logs_bucket_name" {
  name      = "/${terraform.workspace}/foundation/s3-logs/name"
  type      = "String"
  overwrite = true
  value     = aws_s3_bucket.infra_logs.id
}