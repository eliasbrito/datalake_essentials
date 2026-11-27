################################################################################
# RASCUNHOS INTERNOS (Ativação dos Logs de Auditoria)
################################################################################

locals {
  export_attributes = ["arn", "name"]

  raw_enable_logging     = var.raw_enable_logging == "Enabled" ? data.aws_ssm_parameter.logging_bucket_name.value : ""
  cleaned_enable_logging = var.cleaned_enable_logging == "Enabled" ? data.aws_ssm_parameter.logging_bucket_name.value : ""
  curated_enable_logging = var.curated_enable_logging == "Enabled" ? data.aws_ssm_parameter.logging_bucket_name.value : ""
  support_enable_logging = var.support_enable_logging == "Enabled" ? data.aws_ssm_parameter.logging_bucket_name.value : ""
}

################################################################################
# DATA INPUT CONFIGURATION (Leitura da Camada 000-foundation)
################################################################################

data "aws_caller_identity" "current" {}

# Nome do bucket de logs criado na Fundação
data "aws_ssm_parameter" "logging_bucket_name" {
  name = "/${terraform.workspace}/foundation/s3-logs/name"
}

# Endereço da chave mestra KMS criada na Fundação
data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

################################################################################
# RESOURCE CONFIGURATION (Criação dos 4 Buckets via Módulo)
################################################################################

# RAW BUCKET (Bronze)
module "raw_s3_bucket" {
  source = "../../modules/s3-buckets"

  aws_region        = var.aws_region
  account_id        = data.aws_caller_identity.current.account_id
  bucket_prefix     = var.raw_bucket_prefix
  enable_versioning = var.raw_enable_versioning
  enable_logging    = local.raw_enable_logging
  bucket_acl        = var.raw_bucket_acl
  kms_key_arn       = data.aws_ssm_parameter.kms_key_arn.value
}

# CLEANED BUCKET (Silver)
module "cleaned_s3_bucket" {
  source = "../../modules/s3-buckets"

  aws_region        = var.aws_region
  account_id        = data.aws_caller_identity.current.account_id
  bucket_prefix     = var.cleaned_bucket_prefix
  enable_versioning = var.cleaned_enable_versioning
  enable_logging    = local.cleaned_enable_logging
  bucket_acl        = var.cleaned_bucket_acl
  kms_key_arn       = data.aws_ssm_parameter.kms_key_arn.value
}

# CURATED BUCKET (Gold)
module "curated_s3_bucket" {
  source = "../../modules/s3-buckets"

  aws_region        = var.aws_region
  account_id        = data.aws_caller_identity.current.account_id
  bucket_prefix     = var.curated_bucket_prefix
  enable_versioning = var.curated_enable_versioning
  enable_logging    = local.curated_enable_logging
  bucket_acl        = var.curated_bucket_acl
  kms_key_arn       = data.aws_ssm_parameter.kms_key_arn.value
}

# SUPPORT BUCKET (Suporte)
module "support_s3_bucket" {
  source = "../../modules/s3-buckets"

  aws_region        = var.aws_region
  account_id        = data.aws_caller_identity.current.account_id
  bucket_prefix     = var.support_bucket_prefix
  enable_versioning = var.support_enable_versioning
  enable_logging    = local.support_enable_logging
  bucket_acl        = var.support_bucket_acl
  kms_key_arn       = data.aws_ssm_parameter.kms_key_arn.value
}

################################################################################
# PARAMETER STORE OUTPUTS 
################################################################################

# RAW BUCKET
resource "aws_ssm_parameter" "ssm_param_raw_bucket" {
  count     = length(local.export_attributes)
  name      = "/${terraform.workspace}/${var.raw_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? module.raw_s3_bucket.bucket_arn : module.raw_s3_bucket.bucket_id
}

# CLEANED BUCKET
resource "aws_ssm_parameter" "ssm_param_cleaned_bucket" {
  count     = length(local.export_attributes)
  name      = "/${terraform.workspace}/${var.cleaned_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? module.cleaned_s3_bucket.bucket_arn : module.cleaned_s3_bucket.bucket_id
}

# CURATED BUCKET
resource "aws_ssm_parameter" "ssm_param_curated_bucket" {
  count     = length(local.export_attributes)
  name      = "/${terraform.workspace}/${var.curated_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? module.curated_s3_bucket.bucket_arn : module.curated_s3_bucket.bucket_id
}

# SUPPORT BUCKET
resource "aws_ssm_parameter" "ssm_param_support_bucket" {
  count     = length(local.export_attributes)
  name      = "/${terraform.workspace}/${var.support_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? module.support_s3_bucket.bucket_arn : module.support_s3_bucket.bucket_id
}