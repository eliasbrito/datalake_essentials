variable "enable_dynamodb_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do dynamodb na VPC"
  type        = bool
  default     = false
}

variable "enable_public_dynamodb_endpoint" {
  description = "Se deve habilitar o VPC Endpoint do dynamodb para sub-redes públicas"
  type        = bool
  default     = false
}

variable "dynamodb_endpoint_type" {
  description = "Tipo do VPC endpoint do dynamodb. Observação: o suporte ao tipo Interface para o dynamodb ainda não está disponível"
  type        = string
  default     = "Gateway"
}

variable "dynamodb_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint de interface do dynamodb"
  type        = list(string)
  default     = []
}

variable "dynamodb_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint de interface do dynamodb. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "dynamodb_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint de interface do dynamodb"
  type        = bool
  default     = false
}

variable "dynamodb_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "enable_public_s3_endpoint" {
  description = "Se deve habilitar o VPC Endpoint do S3 para sub-redes públicas"
  type        = bool
  default     = false
}

variable "enable_s3_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do S3 na VPC"
  type        = bool
  default     = false
}

variable "s3_endpoint_type" {
  description = "Tipo do VPC endpoint do S3. Observação: o suporte ao tipo Interface para o S3 está disponível apenas no provedor AWS 3.10 e posterior"
  type        = string
  default     = "Gateway"
}

variable "s3_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint de interface do S3"
  type        = list(string)
  default     = []
}

variable "s3_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint de interface do S3. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "s3_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint de interface do S3"
  type        = bool
  default     = false
}

variable "s3_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "enable_codeartifact_api_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Codeartifact API na VPC"
  type        = bool
  default     = false
}

variable "codeartifact_api_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Codeartifact API"
  type        = list(string)
  default     = []
}

variable "codeartifact_api_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Codeartifact API. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "codeartifact_api_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Codeartifact API"
  type        = bool
  default     = false
}

variable "enable_codeartifact_repositories_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Codeartifact repositories na VPC"
  type        = bool
  default     = false
}

variable "codeartifact_repositories_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Codeartifact repositories"
  type        = list(string)
  default     = []
}

variable "codeartifact_repositories_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Codeartifact repositories. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "codeartifact_repositories_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Codeartifact repositories"
  type        = bool
  default     = false
}

variable "enable_codebuild_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Codebuild na VPC"
  type        = bool
  default     = false
}

variable "codebuild_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Codebuild"
  type        = list(string)
  default     = []
}

variable "codebuild_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Codebuild. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "codebuild_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "codebuild_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Codebuild"
  type        = bool
  default     = false
}

variable "enable_codecommit_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Codecommit na VPC"
  type        = bool
  default     = false
}

variable "codecommit_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Codecommit"
  type        = list(string)
  default     = []
}

variable "codecommit_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Codecommit. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "codecommit_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "codecommit_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Codecommit"
  type        = bool
  default     = false
}

variable "enable_git_codecommit_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Git Codecommit na VPC"
  type        = bool
  default     = false
}

variable "git_codecommit_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Git Codecommit"
  type        = list(string)
  default     = []
}

variable "git_codecommit_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Git Codecommit. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "git_codecommit_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Git Codecommit"
  type        = bool
  default     = false
}

variable "enable_config_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do config na VPC"
  type        = bool
  default     = false
}

variable "config_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do config"
  type        = list(string)
  default     = []
}

variable "config_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do config. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "config_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do config"
  type        = bool
  default     = false
}

variable "enable_sqs_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do SQS na VPC"
  type        = bool
  default     = false
}

variable "sqs_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do SQS"
  type        = list(string)
  default     = []
}

variable "sqs_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do SQS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "sqs_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "sqs_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do SQS"
  type        = bool
  default     = false
}

variable "enable_lambda_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Lambda na VPC"
  type        = bool
  default     = false
}

variable "lambda_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Lambda"
  type        = list(string)
  default     = []
}

variable "lambda_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Lambda. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "lambda_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Lambda"
  type        = bool
  default     = false
}

variable "enable_ssm_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do SSM na VPC"
  type        = bool
  default     = false
}

variable "ssm_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do SSM"
  type        = list(string)
  default     = []
}

variable "ssm_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do SSM. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "ssm_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do SSM"
  type        = bool
  default     = false
}

variable "enable_secretsmanager_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Secrets Manager na VPC"
  type        = bool
  default     = false
}

variable "secretsmanager_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Secrets Manager"
  type        = list(string)
  default     = []
}

variable "secretsmanager_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Secrets Manager. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "secretsmanager_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "secretsmanager_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Secrets Manager"
  type        = bool
  default     = false
}

variable "enable_apigw_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do API Gateway na VPC"
  type        = bool
  default     = false
}

variable "apigw_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do API GW"
  type        = list(string)
  default     = []
}

variable "apigw_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "apigw_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do API GW"
  type        = bool
  default     = false
}

variable "apigw_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do API GW. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "enable_ssmmessages_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do SSMMESSAGES na VPC"
  type        = bool
  default     = false
}

variable "ssmmessages_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do SSMMESSAGES"
  type        = list(string)
  default     = []
}

variable "ssmmessages_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do SSMMESSAGES. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "ssmmessages_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do SSMMESSAGES"
  type        = bool
  default     = false
}

variable "enable_textract_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Textract na VPC"
  type        = bool
  default     = false
}

variable "textract_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Textract"
  type        = list(string)
  default     = []
}

variable "textract_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Textract. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "textract_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Textract"
  type        = bool
  default     = false
}

variable "enable_transferserver_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Transfer Server na VPC"
  type        = bool
  default     = false
}

variable "transferserver_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Transfer Server"
  type        = list(string)
  default     = []
}

variable "transferserver_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Transfer Server. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "transferserver_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Transfer Server"
  type        = bool
  default     = false
}

variable "enable_ec2_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do EC2 na VPC"
  type        = bool
  default     = false
}

variable "ec2_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do EC2"
  type        = list(string)
  default     = []
}

variable "ec2_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "ec2_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do EC2"
  type        = bool
  default     = false
}

variable "ec2_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do EC2. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "enable_ec2messages_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do EC2MESSAGES na VPC"
  type        = bool
  default     = false
}

variable "ec2messages_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do EC2MESSAGES"
  type        = list(string)
  default     = []
}

variable "ec2messages_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do EC2MESSAGES"
  type        = bool
  default     = false
}

variable "ec2messages_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do EC2MESSAGES. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}


variable "enable_ec2_autoscaling_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do EC2 Autoscaling na VPC"
  type        = bool
  default     = false
}

variable "ec2_autoscaling_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do EC2 Autoscaling"
  type        = list(string)
  default     = []
}

variable "ec2_autoscaling_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "ec2_autoscaling_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do EC2 Autoscaling"
  type        = bool
  default     = false
}

variable "ec2_autoscaling_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do EC2 Autoscaling. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "enable_ecr_api_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do ecr api na VPC"
  type        = bool
  default     = false
}

variable "ecr_api_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do ECR api. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "ecr_api_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "ecr_api_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do ECR API"
  type        = bool
  default     = false
}

variable "ecr_api_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do ECR API"
  type        = list(string)
  default     = []
}

variable "enable_ecr_dkr_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do ecr dkr na VPC"
  type        = bool
  default     = false
}

variable "ecr_dkr_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do ECR dkr. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "ecr_dkr_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "ecr_dkr_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do ECR DKR"
  type        = bool
  default     = false
}

variable "ecr_dkr_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do ECR DKR"
  type        = list(string)
  default     = []
}

variable "enable_kms_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do KMS na VPC"
  type        = bool
  default     = false
}

variable "kms_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do KMS"
  type        = list(string)
  default     = []
}

variable "kms_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do KMS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "kms_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "kms_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do KMS"
  type        = bool
  default     = false
}

variable "enable_ecs_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do ECS na VPC"
  type        = bool
  default     = false
}

variable "ecs_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do ECS"
  type        = list(string)
  default     = []
}

variable "ecs_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do ECS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "ecs_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do ECS"
  type        = bool
  default     = false
}

variable "enable_ecs_agent_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do ECS Agent na VPC"
  type        = bool
  default     = false
}

variable "ecs_agent_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do ECS Agent"
  type        = list(string)
  default     = []
}

variable "ecs_agent_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do ECS Agent. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "ecs_agent_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do ECS Agent"
  type        = bool
  default     = false
}

variable "enable_ecs_telemetry_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do ECS Telemetry na VPC"
  type        = bool
  default     = false
}

variable "ecs_telemetry_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do ECS Telemetry"
  type        = list(string)
  default     = []
}

variable "ecs_telemetry_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do ECS Telemetry. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "ecs_telemetry_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do ECS Telemetry"
  type        = bool
  default     = false
}

variable "enable_sns_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do SNS na VPC"
  type        = bool
  default     = false
}

variable "sns_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do SNS"
  type        = list(string)
  default     = []
}

variable "sns_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do SNS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "sns_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "sns_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do SNS"
  type        = bool
  default     = false
}

variable "enable_monitoring_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do CloudWatch Monitoring na VPC"
  type        = bool
  default     = false
}

variable "monitoring_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do CloudWatch Monitoring"
  type        = list(string)
  default     = []
}

variable "monitoring_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do CloudWatch Monitoring. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "monitoring_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "monitoring_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do CloudWatch Monitoring"
  type        = bool
  default     = false
}

variable "enable_elasticloadbalancing_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Elastic Load Balancing na VPC"
  type        = bool
  default     = false
}

variable "elasticloadbalancing_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Elastic Load Balancing"
  type        = list(string)
  default     = []
}

variable "elasticloadbalancing_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Elastic Load Balancing. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "elasticloadbalancing_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "elasticloadbalancing_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Elastic Load Balancing"
  type        = bool
  default     = false
}

variable "enable_events_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do CloudWatch Events na VPC"
  type        = bool
  default     = false
}

variable "events_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do CloudWatch Events"
  type        = list(string)
  default     = []
}

variable "events_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do CloudWatch Events. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "events_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "events_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do CloudWatch Events"
  type        = bool
  default     = false
}

variable "enable_logs_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do CloudWatch Logs na VPC"
  type        = bool
  default     = false
}

variable "logs_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do CloudWatch Logs"
  type        = list(string)
  default     = []
}

variable "logs_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do CloudWatch Logs. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "logs_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "logs_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do CloudWatch Logs"
  type        = bool
  default     = false
}

variable "enable_cloudtrail_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do CloudTrail na VPC"
  type        = bool
  default     = false
}

variable "cloudtrail_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do CloudTrail"
  type        = list(string)
  default     = []
}

variable "cloudtrail_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do CloudTrail. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "cloudtrail_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do CloudTrail"
  type        = bool
  default     = false
}

variable "enable_kinesis_streams_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Kinesis Streams na VPC"
  type        = bool
  default     = false
}

variable "kinesis_streams_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Kinesis Streams"
  type        = list(string)
  default     = []
}

variable "kinesis_streams_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Kinesis Streams. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "kinesis_streams_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "kinesis_streams_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Kinesis Streams"
  type        = bool
  default     = false
}

variable "enable_kinesis_firehose_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Kinesis Firehose na VPC"
  type        = bool
  default     = false
}

variable "kinesis_firehose_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Kinesis Firehose"
  type        = list(string)
  default     = []
}

variable "kinesis_firehose_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Kinesis Firehose. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "kinesis_firehose_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "kinesis_firehose_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Kinesis Firehose"
  type        = bool
  default     = false
}

variable "enable_glue_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Glue na VPC"
  type        = bool
  default     = false
}

variable "glue_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Glue"
  type        = list(string)
  default     = []
}

variable "glue_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Glue. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "glue_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Glue"
  type        = bool
  default     = false
}

variable "enable_sagemaker_notebook_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Sagemaker Notebook na VPC"
  type        = bool
  default     = false
}

variable "sagemaker_notebook_endpoint_region" {
  description = "Região a ser usada para o endpoint do Sagemaker Notebook"
  type        = string
  default     = ""
}

variable "sagemaker_notebook_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Sagemaker Notebook"
  type        = list(string)
  default     = []
}

variable "sagemaker_notebook_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Sagemaker Notebook. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "sagemaker_notebook_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "sagemaker_notebook_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Sagemaker Notebook"
  type        = bool
  default     = false
}

variable "enable_sts_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do STS na VPC"
  type        = bool
  default     = false
}

variable "sts_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do STS"
  type        = list(string)
  default     = []
}

variable "sts_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do STS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "sts_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "sts_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do STS"
  type        = bool
  default     = false
}

variable "enable_cloudformation_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Cloudformation na VPC"
  type        = bool
  default     = false
}

variable "cloudformation_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Cloudformation"
  type        = list(string)
  default     = []
}

variable "cloudformation_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Cloudformation. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "cloudformation_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Cloudformation"
  type        = bool
  default     = false
}
variable "enable_codepipeline_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do CodePipeline na VPC"
  type        = bool
  default     = false
}

variable "codepipeline_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do CodePipeline"
  type        = list(string)
  default     = []
}

variable "codepipeline_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do CodePipeline. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "codepipeline_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do CodePipeline"
  type        = bool
  default     = false
}

variable "enable_appmesh_envoy_management_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do AppMesh na VPC"
  type        = bool
  default     = false
}

variable "appmesh_envoy_management_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do AppMesh"
  type        = list(string)
  default     = []
}

variable "appmesh_envoy_management_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do AppMesh. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "appmesh_envoy_management_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do AppMesh"
  type        = bool
  default     = false
}
variable "enable_servicecatalog_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Service Catalog na VPC"
  type        = bool
  default     = false
}

variable "servicecatalog_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Service Catalog"
  type        = list(string)
  default     = []
}

variable "servicecatalog_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Service Catalog. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "servicecatalog_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Service Catalog"
  type        = bool
  default     = false
}
variable "enable_storagegateway_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Storage Gateway na VPC"
  type        = bool
  default     = false
}

variable "storagegateway_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Storage Gateway"
  type        = list(string)
  default     = []
}

variable "storagegateway_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Storage Gateway. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "storagegateway_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Storage Gateway"
  type        = bool
  default     = false
}
variable "enable_transfer_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Transfer na VPC"
  type        = bool
  default     = false
}

variable "transfer_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Transfer"
  type        = list(string)
  default     = []
}

variable "transfer_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Transfer. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "transfer_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Transfer"
  type        = bool
  default     = false
}
variable "enable_sagemaker_api_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do SageMaker API na VPC"
  type        = bool
  default     = false
}

variable "sagemaker_api_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do SageMaker API"
  type        = list(string)
  default     = []
}

variable "sagemaker_api_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do SageMaker API. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "sagemaker_api_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "sagemaker_api_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do SageMaker API"
  type        = bool
  default     = false
}
variable "enable_sagemaker_runtime_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do SageMaker Runtime na VPC"
  type        = bool
  default     = false
}

variable "sagemaker_runtime_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do SageMaker Runtime"
  type        = list(string)
  default     = []
}

variable "sagemaker_runtime_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do SageMaker Runtime. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "sagemaker_runtime_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "sagemaker_runtime_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do SageMaker Runtime"
  type        = bool
  default     = false
}

variable "enable_appstream_api_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do AppStream API na VPC"
  type        = bool
  default     = false
}

variable "appstream_api_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do AppStream API"
  type        = list(string)
  default     = []
}

variable "appstream_api_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do AppStream API. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "appstream_api_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do AppStream API"
  type        = bool
  default     = false
}

variable "enable_appstream_streaming_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do AppStream Streaming na VPC"
  type        = bool
  default     = false
}

variable "appstream_streaming_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do AppStream Streaming"
  type        = list(string)
  default     = []
}

variable "appstream_streaming_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do AppStream Streaming. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "appstream_streaming_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do AppStream Streaming"
  type        = bool
  default     = false
}

variable "enable_athena_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Athena na VPC"
  type        = bool
  default     = false
}

variable "athena_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Athena"
  type        = list(string)
  default     = []
}

variable "athena_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Athena. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "athena_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "athena_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Athena"
  type        = bool
  default     = false
}

variable "enable_rekognition_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Rekognition na VPC"
  type        = bool
  default     = false
}

variable "rekognition_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Rekognition"
  type        = list(string)
  default     = []
}

variable "rekognition_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Rekognition. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "rekognition_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "rekognition_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Rekognition"
  type        = bool
  default     = false
}

variable "enable_efs_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do EFS na VPC"
  type        = bool
  default     = false
}

variable "efs_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do EFS"
  type        = list(string)
  default     = []
}

variable "efs_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do EFS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "efs_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "efs_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do EFS"
  type        = bool
  default     = false
}

variable "enable_cloud_directory_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Cloud Directory na VPC"
  type        = bool
  default     = false
}

variable "cloud_directory_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Cloud Directory"
  type        = list(string)
  default     = []
}

variable "cloud_directory_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Cloud Directory. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "cloud_directory_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "cloud_directory_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Cloud Directory"
  type        = bool
  default     = false
}

variable "enable_ses_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do SES na VPC"
  type        = bool
  default     = false
}

variable "ses_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do SES"
  type        = list(string)
  default     = []
}

variable "ses_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do SES. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "enable_auto_scaling_plans_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Auto Scaling Plans na VPC"
  type        = bool
  default     = false
}

variable "auto_scaling_plans_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Auto Scaling Plans"
  type        = list(string)
  default     = []
}

variable "auto_scaling_plans_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Auto Scaling Plans. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "auto_scaling_plans_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "auto_scaling_plans_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Auto Scaling Plans"
  type        = bool
  default     = false
}

variable "ses_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do SES"
  type        = bool
  default     = false
}

variable "enable_workspaces_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Workspaces na VPC"
  type        = bool
  default     = false
}

variable "workspaces_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Workspaces"
  type        = list(string)
  default     = []
}

variable "workspaces_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Workspaces. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "workspaces_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "workspaces_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Workspaces"
  type        = bool
  default     = false
}

variable "enable_access_analyzer_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Access Analyzer na VPC"
  type        = bool
  default     = false
}

variable "access_analyzer_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Access Analyzer"
  type        = list(string)
  default     = []
}

variable "access_analyzer_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Access Analyzer. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "access_analyzer_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "access_analyzer_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Access Analyzer"
  type        = bool
  default     = false
}

variable "enable_ebs_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do EBS na VPC"
  type        = bool
  default     = false
}

variable "ebs_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do EBS"
  type        = list(string)
  default     = []
}

variable "ebs_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do EBS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "ebs_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do EBS"
  type        = bool
  default     = false
}

variable "enable_datasync_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Data Sync na VPC"
  type        = bool
  default     = false
}

variable "datasync_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Data Sync"
  type        = list(string)
  default     = []
}

variable "datasync_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Data Sync. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "datasync_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Data Sync"
  type        = bool
  default     = false
}

variable "enable_elastic_inference_runtime_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Elastic Inference Runtime na VPC"
  type        = bool
  default     = false
}

variable "elastic_inference_runtime_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Elastic Inference Runtime"
  type        = list(string)
  default     = []
}

variable "elastic_inference_runtime_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Elastic Inference Runtime. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "elastic_inference_runtime_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Elastic Inference Runtime"
  type        = bool
  default     = false
}

variable "enable_sms_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do SMS na VPC"
  type        = bool
  default     = false
}

variable "sms_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do SMS"
  type        = list(string)
  default     = []
}

variable "sms_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do SMS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "sms_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do SMS"
  type        = bool
  default     = false
}

variable "enable_emr_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do EMR na VPC"
  type        = bool
  default     = false
}

variable "emr_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do EMR"
  type        = list(string)
  default     = []
}

variable "emr_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do EMR. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "emr_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "emr_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do EMR"
  type        = bool
  default     = false
}

variable "enable_qldb_session_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do QLDB Session na VPC"
  type        = bool
  default     = false
}

variable "qldb_session_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do QLDB Session"
  type        = list(string)
  default     = []
}

variable "qldb_session_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do QLDB Session. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "qldb_session_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do QLDB Session"
  type        = bool
  default     = false
}

variable "enable_elasticbeanstalk_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Elastic Beanstalk na VPC"
  type        = bool
  default     = false
}

variable "elasticbeanstalk_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Elastic Beanstalk"
  type        = list(string)
  default     = []
}

variable "elasticbeanstalk_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Elastic Beanstalk. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "elasticbeanstalk_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "elasticbeanstalk_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Elastic Beanstalk"
  type        = bool
  default     = false
}

variable "enable_elasticbeanstalk_health_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Elastic Beanstalk Health na VPC"
  type        = bool
  default     = false
}

variable "elasticbeanstalk_health_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Elastic Beanstalk Health"
  type        = list(string)
  default     = []
}

variable "elasticbeanstalk_health_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Elastic Beanstalk Health. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "elasticbeanstalk_health_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Elastic Beanstalk Health"
  type        = bool
  default     = false
}

variable "enable_states_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do Step Function na VPC"
  type        = bool
  default     = false
}

variable "states_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do Step Function"
  type        = list(string)
  default     = []
}

variable "states_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do Step Function. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "states_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "states_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do Step Function"
  type        = bool
  default     = false
}

variable "enable_rds_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do RDS na VPC"
  type        = bool
  default     = false
}

variable "rds_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do RDS"
  type        = list(string)
  default     = []
}

variable "rds_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do RDS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "rds_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do RDS"
  type        = bool
  default     = false
}

variable "enable_codedeploy_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do CodeDeploy na VPC"
  type        = bool
  default     = false
}

variable "codedeploy_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do CodeDeploy"
  type        = list(string)
  default     = []
}

variable "codedeploy_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do CodeDeploy. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "codedeploy_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do CodeDeploy"
  type        = bool
  default     = false
}

variable "enable_codedeploy_commands_secure_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do CodeDeploy Commands Secure na VPC"
  type        = bool
  default     = false
}

variable "codedeploy_commands_secure_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do CodeDeploy Commands Secure"
  type        = list(string)
  default     = []
}

variable "codedeploy_commands_secure_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do CodeDeploy Commands Secure. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "codedeploy_commands_secure_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do CodeDeploy Commands Secure"
  type        = bool
  default     = false
}

variable "enable_acm_pca_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do ACM PCA na VPC"
  type        = bool
  default     = false
}

variable "acm_pca_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do ACM PCA"
  type        = list(string)
  default     = []
}

variable "acm_pca_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do ACM PCA. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "acm_pca_endpoint_policy" {
  description = "Uma política para anexar ao endpoint que controla o acesso ao serviço. O padrão é acesso total"
  type        = string
  default     = null
}

variable "acm_pca_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do ACM PCA"
  type        = bool
  default     = false
}

variable "enable_dms_endpoint" {
  description = "Deve ser true se você quiser provisionar um endpoint do DMS na VPC"
  type        = bool
  default     = false
}

variable "dms_endpoint_security_group_ids" {
  description = "O ID de um ou mais grupos de segurança a serem associados à interface de rede para o endpoint do DMS"
  type        = list(string)
  default     = []
}

variable "dms_endpoint_subnet_ids" {
  description = "O ID de uma ou mais sub-redes nas quais criar uma interface de rede para o endpoint do DMS. Apenas uma única sub-rede dentro de uma AZ é suportada. Se omitido, as sub-redes privadas serão usadas."
  type        = list(string)
  default     = []
}

variable "dms_endpoint_private_dns_enabled" {
  description = "Se deve ou não associar uma zona hospedada privada à VPC especificada para o endpoint do DMS"
  type        = bool
  default     = false
}

variable "vpc_endpoint_tags" {
  description = "Tags adicionais para os VPC Endpoints"
  type        = map(string)
  default     = {}
}

variable "vpc_id" {
  type        = string
  description = "O ID da VPC na qual o endpoint será usado"
}

variable "nat_gateway_count" {
  type        = number
  description = "O número de NAT Gateways existentes nesta VPC"
}

variable "private_route_table_ids" {
  type        = list(string)
  description = "O ID de uma ou mais tabelas de rotas a serem associadas ao VPC Endpoint."
  default     = []
}

variable "intra_route_table_ids" {
  type        = list(string)
  description = "O ID de uma ou mais tabelas de rotas a serem associadas ao VPC Endpoint."
  default     = []
}

variable "public_route_table_ids" {
  type        = list(string)
  description = "O ID de uma ou mais tabelas de rotas a serem associadas ao VPC Endpoint."
  default     = []
}