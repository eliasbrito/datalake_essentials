################################################################################
# DATA INPUT CONFIGURATION (Parameter Store)
################################################################################

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

# buckets S3 (Camada 200)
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

# Crachás e Bancos do Catálogo e Processamento (Camada 300)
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

# Crachá de Visualização (Camada 500)
data "aws_ssm_parameter" "quicksight_role_arn" {
  name = "/${terraform.workspace}/quicksight-role/arn"
}

################################################################################
# LAKE FORMATION MODULE 
################################################################################

module "lakeformation" {
  source = "../../modules/lakeformation"

  project_name = var.project_name
  kms_key_arn  = data.aws_ssm_parameter.kms_key_arn.value

  # 1. buckets que serão registrados sob governança
  buckets_to_register = {
    support = data.aws_ssm_parameter.support_bucket_arn.value
    raw     = data.aws_ssm_parameter.raw_bucket_arn.value
    cleaned = data.aws_ssm_parameter.cleaned_bucket_arn.value
    curated = data.aws_ssm_parameter.curated_bucket_arn.value
  }

  # 2. Permissões físicas nos buckets (incluindo porta pronta para o Conector Padrão no Raw)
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
      quicksight_curated_bucket = {
        principal  = data.aws_ssm_parameter.quicksight_role_arn.value
        bucket_key = "curated"
      }
      quicksight_support_bucket = {
        principal  = data.aws_ssm_parameter.quicksight_role_arn.value
        bucket_key = "support"
      }
    },
    {
      for idx, role_arn in var.extra_raw_access_role_arns : "extra_raw_${idx}" => {
        principal  = role_arn
        bucket_key = "raw"
      }
    }
  )

  # 3. Permissões nas estantes (Databases) do Glue Catalog
  database_permissions = {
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
    quicksight_curated_db = {
      principal     = "IAM_ALLOWED_PRINCIPALS"
      database_name = data.aws_ssm_parameter.curated_database_name.value
      permissions   = ["ALL"]
    }
  }

  # 4. Permissões em todas as tabelas (wildcard) de cada estante
  table_wildcard_permissions = {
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
    quicksight_curated_tables = {
      principal     = data.aws_ssm_parameter.quicksight_role_arn.value
      database_name = data.aws_ssm_parameter.curated_database_name.value
      permissions   = ["ALL"]
    }
  }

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
# PARAMETER STORE OUTPUT 
################################################################################

resource "aws_ssm_parameter" "lakeformation_role_arn" {
  name      = "/${terraform.workspace}/lakeformation-role/arn"
  type      = "String"
  overwrite = true
  value     = module.lakeformation.lakeformation_role_arn
}