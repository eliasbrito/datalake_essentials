######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_secretsmanager_random_password" "db_password" {
  password_length            = 20
  exclude_punctuation        = true
  exclude_characters         = false
  exclude_lowercase          = false
  exclude_numbers            = false
  exclude_uppercase          = false
  include_space              = false
  require_each_included_type = true
}

resource "aws_secretsmanager_secret" "rds_credentials" {
  name        = "${module.workspace.organization}-om-rds-credential-${module.workspace.environment}"
  description = "RDS Postgres OpenMetadata credentials"
  tags = {
    Name = "${module.workspace.organization}-om-rds-credential-${module.workspace.environment}"
  }
}

resource "aws_secretsmanager_secret_version" "rds_credentials_version" {
  secret_id = aws_secretsmanager_secret.rds_credentials.id
  secret_string = jsonencode({
    username = var.rds_username
    password = data.aws_secretsmanager_random_password.db_password.random_password
  })
}

resource "aws_ssm_parameter" "rds_secret_id" {
  name  = "/${module.workspace.environment}/rds/secret-id"
  type  = "String"
  value = aws_secretsmanager_secret.rds_credentials.id
}

resource "aws_ssm_parameter" "rds_secret_version_arn" {
  name  = "/${module.workspace.environment}/rds/secret-version-arn"
  type  = "String"
  value = aws_secretsmanager_secret_version.rds_credentials_version.arn
}

