################################################################################
# DATA SOURCES
################################################################################

data "aws_caller_identity" "current" {}

################################################################################
# KMS - CHAVE MESTRA GLOBAL (Segurança de Dados)
################################################################################
resource "aws_kms_key" "datalake_key" {
  description             = "Chave mestra de criptografia global do Data Lake"
  deletion_window_in_days = 30
  enable_key_rotation     = true 

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "Enable IAM User Permissions"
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
  name          = "alias/kms-${terraform.workspace}-datalake-foundation"
  target_key_id = aws_kms_key.datalake_key.key_id
}

################################################################################
# ECR - REPOSITÓRIO DE CONTAINERS (Cargas Massivas / Historical Processing)
################################################################################
resource "aws_ecr_repository" "historical_processing" {
  name                 = "ecr-${terraform.workspace}-datalake-historical"
  image_tag_mutability = "IMMUTABLE" 

  image_scanning_configuration {
    scan_on_push = true 
  }
}

################################################################################
# S3 - AUDITORIA E LOGS 
################################################################################
resource "aws_s3_bucket" "infra_logs" {
  bucket        = "s3-${terraform.workspace}-datalake-logs-${data.aws_caller_identity.current.account_id}"
  force_destroy = false
}

# Encriptação nativa do balde de logs usando a nossa própria chave KMS
resource "aws_s3_bucket_server_side_encryption_configuration" "infra_logs" {
  bucket = aws_s3_bucket.infra_logs.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.datalake_key.arn
      sse_algorithm     = "aws:kms"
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

################################################################################
# PARAMETER STORE OUTPUTS 
################################################################################
resource "aws_ssm_parameter" "kms_key_arn" {
  name  = "/${terraform.workspace}/foundation/kms/arn"
  type  = "String"
  value = aws_kms_key.datalake_key.arn
}

resource "aws_ssm_parameter" "ecr_repository_url" {
  name  = "/${terraform.workspace}/foundation/ecr/url"
  type  = "String"
  value = aws_ecr_repository.historical_processing.repository_url
}

resource "aws_ssm_parameter" "infra_logs_bucket_name" {
  name  = "/${terraform.workspace}/foundation/s3-logs/name"
  type  = "String"
  value = aws_s3_bucket.infra_logs.id
}