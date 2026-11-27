################################################################################
# DATA INPUT CONFIGURATION (Parameter Store)
################################################################################

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

# Buckets S3 (Camada 200)
data "aws_ssm_parameter" "support_bucket_arn" {
  name = "/${terraform.workspace}/support-bucket/arn"
}

data "aws_ssm_parameter" "raw_bucket_arn" {
  name = "/${terraform.workspace}/raw-bucket/arn"
}

data "aws_ssm_parameter" "cleaned_bucket_arn" {
  name = "/${terraform.workspace}/cleaned-bucket/arn"
}

data "aws_ssm_parameter" "curated_bucket_arn" {
  name = "/${terraform.workspace}/curated-bucket/arn"
}

# Crachás e Bancos do Catálogo e Processamento (Camadas 301 e 302)
data "aws_ssm_parameter" "cleaned_crawler_role_arn" {
  name = "/${terraform.workspace}/cleaned-crawler-role/arn"
}

data "aws_ssm_parameter" "curated_crawler_role_arn" {
  name = "/${terraform.workspace}/curated-crawler-role/arn"
}

data "aws_ssm_parameter" "job_raw_to_cleaned_role_arn" {
  name = "/${terraform.workspace}/job-raw-to-cleaned-role/arn"
}

data "aws_ssm_parameter" "job_cleaned_to_curated_role_arn" {
  name = "/${terraform.workspace}/job-cleaned-to-curated-role/arn"
}

data "aws_ssm_parameter" "cleaned_database_name" {
  name = "/${terraform.workspace}/cleaned-database/name"
}

data "aws_ssm_parameter" "curated_database_name" {
  name = "/${terraform.workspace}/curated-database/name"
}

# Crachás do Conector Padrão de APIs (Camadas 304 e 305 — condicional)
data "aws_ssm_parameter" "api_glue_role_arn" {
  count = var.enable_api_connectors_permissions ? 1 : 0
  name  = "/${terraform.workspace}/api-connector-glue/role-arn"
}

data "aws_ssm_parameter" "api_lambda_role_arn" {
  count = var.enable_api_connectors_permissions ? 1 : 0
  name  = "/${terraform.workspace}/api-connector-lambda/role-arn"
}

# Crachá de Visualização (Camada 501 — condicional para proteção FinOps)
data "aws_ssm_parameter" "quicksight_role_arn" {
  count = var.enable_quicksight_permissions ? 1 : 0
  name  = "/${terraform.workspace}/quicksight-role/arn"
}

################################################################################
# LAKE FORMATION MODULE (Governança Centralizada de Buckets, Bancos e Tabelas)
################################################################################

module "lakeformation" {
  source = "../../modules/lakeformation"

  project_name = var.project_name
  kms_key_arn  = data.aws_ssm_parameter.kms_key_arn.value

  # 1. Buckets que serão registrados sob governança
  buckets_to_register = {
    support = data.aws_ssm_parameter.support_bucket_arn.value
    raw     = data.aws_ssm_parameter.raw_bucket_arn.value
    cleaned = data.aws_ssm_parameter.cleaned_bucket_arn.value
    curated = data.aws_ssm_parameter.curated_bucket_arn.value
  }

  # 2. Permissões físicas nos buckets (com integração automática dos Conectores 304/305)
  data_location_permissions = merge(
    {
      crawler_cleaned_bucket = {
        principal  = data.aws_ssm_parameter.cleaned_crawler_role_arn.value
        bucket_key = "cleaned"
      }
      crawler_curated_bucket = {
        principal  = data.aws_ssm_parameter.curated_crawler_role_arn.value
        bucket_key = "curated"
      }
      job_raw_to_cleaned_raw = {
        principal  = data.aws_ssm_parameter.job_raw_to_cleaned_role_arn.value
        bucket_key = "raw"
      }
      job_raw_to_cleaned_cleaned = {
        principal  = data.aws_ssm_parameter.job_raw_to_cleaned_role_arn.value
        bucket_key = "cleaned"
      }
      job_cleaned_to_curated_cleaned = {
        principal  = data.aws_ssm_parameter.job_cleaned_to_curated_role_arn.value
        bucket_key = "cleaned"
      }
      job_cleaned_to_curated_curated = {
        principal  = data.aws_ssm_parameter.job_cleaned_to_curated_role_arn.value
        bucket_key = "curated"
      }
    },
    var.enable_api_connectors_permissions ? tomap({
      api_connector_glue_raw = {
        principal  = data.aws_ssm_parameter.api_glue_role_arn[0].value
        bucket_key = "raw"
      }
      api_connector_lambda_raw = {
        principal  = data.aws_ssm_parameter.api_lambda_role_arn[0].value
        bucket_key = "raw"
      }
    }) : tomap({}),
    var.enable_quicksight_permissions ? tomap({
      quicksight_curated_bucket = {
        principal  = data.aws_ssm_parameter.quicksight_role_arn[0].value
        bucket_key = "curated"
      }
      quicksight_support_bucket = {
        principal  = data.aws_ssm_parameter.quicksight_role_arn[0].value
        bucket_key = "support"
      }
    }) : tomap({}),
    {
      for idx, role_arn in var.extra_raw_access_role_arns : "extra_raw_${idx}" => {
        principal  = role_arn
        bucket_key = "raw"
      }
    }
  )

  # 3. Permissões nas estantes (Databases) do Glue Catalog
  database_permissions = merge(
    {
      crawler_cleaned_db = {
        principal     = data.aws_ssm_parameter.cleaned_crawler_role_arn.value
        database_name = data.aws_ssm_parameter.cleaned_database_name.value
        permissions   = ["ALL"]
      }
      crawler_curated_db = {
        principal     = data.aws_ssm_parameter.curated_crawler_role_arn.value
        database_name = data.aws_ssm_parameter.curated_database_name.value
        permissions   = ["ALL"]
      }
    },
    var.enable_quicksight_permissions ? tomap({
      quicksight_curated_db = {
        principal     = data.aws_ssm_parameter.quicksight_role_arn[0].value
        database_name = data.aws_ssm_parameter.curated_database_name.value
        permissions   = ["DESCRIBE"]
      }
    }) : tomap({})
  )

  # 4. Permissões em todas as tabelas (wildcard) de cada estante
  table_wildcard_permissions = merge(
    {
      crawler_cleaned_tables = {
        principal     = data.aws_ssm_parameter.cleaned_crawler_role_arn.value
        database_name = data.aws_ssm_parameter.cleaned_database_name.value
        permissions   = ["ALL"]
      }
      crawler_curated_tables = {
        principal     = data.aws_ssm_parameter.curated_crawler_role_arn.value
        database_name = data.aws_ssm_parameter.curated_database_name.value
        permissions   = ["ALL"]
      }
    },
    var.enable_quicksight_permissions ? tomap({
      quicksight_curated_tables = {
        principal     = data.aws_ssm_parameter.quicksight_role_arn[0].value
        database_name = data.aws_ssm_parameter.curated_database_name.value
        permissions   = ["SELECT", "DESCRIBE"]
      }
    }) : tomap({})
  )

  # 5. Permissões em tabelas específicas (opcionais)
  specific_table_permissions = merge(
    {
      for tbl in var.cleaned_tables : "cleaned_${tbl}" => {
        principal     = "IAM_ALLOWED_PRINCIPALS"
        database_name = data.aws_ssm_parameter.cleaned_database_name.value
        table_name    = tbl
        permissions   = ["ALL"]
      }
    },
    {
      for tbl in var.query_tables : "curated_${tbl}" => {
        principal     = "IAM_ALLOWED_PRINCIPALS"
        database_name = data.aws_ssm_parameter.curated_database_name.value
        table_name    = tbl
        permissions   = ["ALL"]
      }
    }
  )
}

################################################################################
# PARAMETER STORE OUTPUT (Publicação da Identificação do Lake Formation)
################################################################################

resource "aws_ssm_parameter" "lakeformation_role_arn" {
  name      = "/${terraform.workspace}/lakeformation-role/arn"
  type      = "String"
  overwrite = true
  value     = module.lakeformation.lakeformation_role_arn
}