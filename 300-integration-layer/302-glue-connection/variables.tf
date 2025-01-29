######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}

variable "connection_type_name" {
  description = "Connection database type name"
  type        = string
  default     = "mysql"
}

# este secret referenciado abaixo não foi criado em nenhuma camada anterior. Criei na mão para teste de deploy
# a ideia desse secret aqui é para ter conexão com RDS se este for criado em algum momento no lake do cliente
variable "secret_secrets_manager_name" {
  description = "AWS Secrets Manager secret name"
  type        = string
  default     = "datalake-essentials-secrets-test-mysql" #voltar o valor para "<secrets_manager_secret_name>" depois do teste de deply
}
