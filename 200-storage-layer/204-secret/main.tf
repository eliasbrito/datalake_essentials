resource "aws_secretsmanager_secret" "sm_datalake_essentials_rds" {
  name        = "${module.workspace.environment}-datalake-essentials-rds-db-credentials"
  description = "Credenciais do banco de dados"
}

resource "aws_secretsmanager_secret_version" "sm_datalake_essentials_rds_version" {
  secret_id = aws_secretsmanager_secret.sm_datalake_essentials_rds.id
  # Insira abaixo os dados de conexão com banco
  secret_string = jsonencode({
    username = "root"
    password = "J3b5@1@1"
    host     = "0.tcp.sa.ngrok.io"
    port     = 18730
    database = "sakila"
  })
}


resource "aws_ssm_parameter" "sm-datalake_essentials-rds-db-credentials_name" {
  name  = "/${module.workspace.environment}/sm-datalake-essentials-rds-db-credentials/name"
  type  = "String"
  value = aws_secretsmanager_secret.sm_datalake_essentials_rds.name
}

resource "aws_ssm_parameter" "sm-datalake_essentials-rds-db-credentials_arn" {
  name  = "/${module.workspace.environment}/sm-datalake-essentials-rds-db-credentials/arn"
  type  = "String"
  value = aws_secretsmanager_secret.sm_datalake_essentials_rds.arn
}