################################################################################
# RASCUNHOS INTERNOS (Padronização do Nome da Função)
################################################################################

locals {
  function_name = "${var.project_name}-api-connector-lambda-${terraform.workspace}"
}

################################################################################
# DATA INPUT CONFIGURATION (Leitura da Fundação, Bucket Raw e Lambda Layer)
################################################################################

data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "raw_bucket_name" {
  name = "/${terraform.workspace}/raw-zone-bucket/name"
}

data "aws_ssm_parameter" "data_eng_utils_layer_arn" {
  name = "/${terraform.workspace}/shared-libs/data-eng-utils/lambda-layer-arn"
}

################################################################################
# IAM ROLE & POLICY (Privilégio Mínimo — Bucket Raw, KMS, Segredos e Logs)
################################################################################

resource "aws_iam_role" "lambda_role" {
  name = "${var.project_name}-api-lambda-role-${terraform.workspace}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "lambda_policy" {
  name        = "${var.project_name}-api-lambda-policy-${terraform.workspace}"
  description = "Política de permissões mínimas para o Conector de API em AWS Lambda"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3ReadWriteRaw"
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          "arn:aws:s3:::${data.aws_ssm_parameter.raw_bucket_name.value}",
          "arn:aws:s3:::${data.aws_ssm_parameter.raw_bucket_name.value}/*"
        ]
      },
      {
        Sid    = "KMSAccess"
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:GenerateDataKey",
          "kms:DescribeKey"
        ]
        Resource = [data.aws_ssm_parameter.kms_key_arn.value]
      },
      {
        Sid    = "SecretsManagerAccess"
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue"
        ]
        Resource = [
          "arn:aws:secretsmanager:${var.aws_region}:${data.aws_caller_identity.current.account_id}:secret:${var.project_name}/${terraform.workspace}/*"
        ]
      },
      {
        Sid    = "CloudWatchLogs"
        Effect = "Allow"
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = [
          "arn:aws:logs:${var.aws_region}:${data.aws_caller_identity.current.account_id}:log-group:/aws/lambda/${local.function_name}",
          "arn:aws:logs:${var.aws_region}:${data.aws_caller_identity.current.account_id}:log-group:/aws/lambda/${local.function_name}:*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_attach" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.lambda_policy.arn
}

################################################################################
# CLOUDWATCH LOG GROUP (FinOps: Validade Automática dos Logs)
################################################################################

resource "aws_cloudwatch_log_group" "lambda_logs" {
  name              = "/aws/lambda/${local.function_name}"
  retention_in_days = var.log_retention_days
}

################################################################################
# COMPACTAÇÃO AUTOMÁTICA DO CÓDIGO (.ZIP NA PASTA BUILDS)
################################################################################

data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/src"
  output_path = "${path.module}/builds/lambda_function_payload.zip"
}

################################################################################
# LAMBDA FUNCTION - CONECTOR PADRÃO DE API 
################################################################################

resource "aws_lambda_function" "generic_api_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  function_name = local.function_name
  role          = aws_iam_role.lambda_role.arn
  handler       = "index.handler"

  runtime     = var.lambda_runtime
  timeout     = var.lambda_timeout
  memory_size = var.lambda_memory_size

  layers = concat(
    [data.aws_ssm_parameter.data_eng_utils_layer_arn.value],
    var.extra_layer_arns
  )

  environment {
    variables = {
      ENVIRONMENT  = terraform.workspace
      PROJECT_NAME = var.project_name
      DEST_BUCKET  = data.aws_ssm_parameter.raw_bucket_name.value
    }
  }

  depends_on = [
    aws_iam_role_policy_attachment.lambda_attach,
    aws_cloudwatch_log_group.lambda_logs
  ]
}

################################################################################
# PARAMETER STORE OUTPUTS 
################################################################################

resource "aws_ssm_parameter" "api_lambda_name" {
  name      = "/${terraform.workspace}/api-connector-lambda/name"
  type      = "String"
  overwrite = true
  value     = aws_lambda_function.generic_api_lambda.function_name
}

resource "aws_ssm_parameter" "api_lambda_arn" {
  name      = "/${terraform.workspace}/api-connector-lambda/arn"
  type      = "String"
  overwrite = true
  value     = aws_lambda_function.generic_api_lambda.arn
}

resource "aws_ssm_parameter" "api_lambda_role_arn" {
  name      = "/${terraform.workspace}/api-connector-lambda/role-arn"
  type      = "String"
  overwrite = true
  value     = aws_iam_role.lambda_role.arn
}