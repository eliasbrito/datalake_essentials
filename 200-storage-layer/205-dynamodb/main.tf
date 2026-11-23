######################################################################################################################
# DATA INPUT CONFIGURATION
# ######################################################################################################################

data "aws_ssm_parameter" "sm-datalake-essentials-rds-db-credentials_name" {
  name = "/${module.workspace.environment}/sm-datalake-essentials-rds-db-credentials/name"
}
######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
resource "aws_dynamodb_table" "dynamodb_config_table" {
  name         = "${module.workspace.organization}-${var.dynamodb_table_name}-${module.workspace.environment}"
  billing_mode = var.dynamodb_table_billing_mode
  hash_key     = var.dynamodb_table_hash_key
  range_key    = var.dynamodb_table_range_key

  attribute {
    name = var.dynamodb_table_hash_key
    type = var.dynamodb_table_hash_key_attribute_type
  }

  attribute {
    name = var.dynamodb_table_range_key
    type = var.dynamodb_table_range_key_attribute_type
  }

  point_in_time_recovery {
    enabled = true
  }

  server_side_encryption {
    enabled = true
  }
}




# Cria os itens no DynamoDB
resource "aws_dynamodb_table_item" "dynamo_items" {
  for_each = {
    for item in local.dynamo_items : item.sk => item
  }

  table_name = aws_dynamodb_table.dynamodb_config_table.name
  hash_key   = "pk"
  range_key  = "sk"

  item = jsonencode({
    "pk"                   = { "S" = "parameters#dl" },
    "sk"                   = { "S" = each.value.sk },
    "rdbms"                = { "S" = each.value.rdbms },
    "database"             = { "S" = each.value.database },
    "date_start"           = { "S" = each.value.date_start },
    "date_end"             = { "S" = each.value.date_end },
    "table_name"           = { "S" = each.value.table_name },
    "pk_datasource"        = { "L" = [for pk in each.value.pk_datasource : { "S" = pk }] },
    "extraction_type"      = { "S" = each.value.extraction_type },
    "column_updated"       = { "L" = [for col in each.value.column_updated : { "S" = col }] },
    "process_service"      = { "S" = each.value.process_service },
    "extraction_period"    = { "S" = each.value.extraction_period },
    "force_run"            = { "S" = each.value.force_run },
    "last_extraction_date" = { "S" = each.value.last_extraction_date },
    "last_execution_date"  = { "S" = each.value.last_execution_date },
    "chunk_size"           = { "S" = each.value.chunk_size },
    "secrets_value_name"   = { "S" = data.aws_ssm_parameter.sm-datalake-essentials-rds-db-credentials_name.value }, # 🔥 Valor da SSM
    "file_path"            = { "S" = each.value.file_path },
    "specific_query"       = { "BOOL" = each.value.specific_query }
  })
}

# Itens locais (ajuste conforme necessário)
locals {
  dynamo_items = [
    {
      sk                   = "sakila.actor",        # Geralmente usamos banco.tabela
      rdbms                = "mysql",               # mysql, mssql, oracle, mariadb, postgresql, etc.
      database             = "sakila",              # banco de dados
      date_start           = "",                    # campo calculado e populado automaticamente
      date_end             = "",                    # campo calculado e populado automaticamente
      table_name           = "actor",               # tabela
      pk_datasource        = ["actor_id"],          # campos que compõem a pk da tabela na origem
      extraction_type      = "incremental",         # incremental ou full
      column_updated       = ["last_update"],       # lista de campos que determinam a busca periódica na tabela de origem (dt_criacao, dt_atualizacao, etc.)
      process_service      = "lambda",              # lambda ou ecs para rodar no fargate processos pesados
      extraction_period    = "24:00",               # intervalo entre as extrações, ou seja, periodicidade da execução.
      force_run            = "N",                   # se 'S' ou 'Y', força a execução mesmo que o intervalo entre execuções seja menor que o definido em extraction_period
      last_extraction_date = "2020-11-17 12:45:53", # Data e hora do registro mais recente encontrado na última extração.
      last_execution_date  = "2025-06-16 16:09:59", # Data e hora da última execução
      chunk_size           = "1000000",             # Número de linhas em cada arquivo parquet de uma extração.
      file_path            = "",                    # Campo populado automaticamente
      specific_query       = false                  # Se a extração não pode usar a carga genérica este campo deve ser true e deve ser criada a função específica
    }
    # ... Acrescente blocos de itens para cada tabela que for extrair
  ]
}


######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################

resource "aws_ssm_parameter" "dynamodb_config_table_name" {
  name  = "/${module.workspace.environment}/dynamodb-${var.dynamodb_table_name}/name"
  type  = "String"
  value = aws_dynamodb_table.dynamodb_config_table.name
}

resource "aws_ssm_parameter" "dynamodb_config_table_arn" {
  name  = "/${module.workspace.environment}/dynamodb-${var.dynamodb_table_name}/arn"
  type  = "String"
  value = aws_dynamodb_table.dynamodb_config_table.arn
}