################################################################################
# DATA INPUT CONFIGURATION 
################################################################################

data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "raw_bucket_name" {
  name = "/${terraform.workspace}/raw-bucket/name"
}

data "aws_ssm_parameter" "data_eng_utils_layer_arn" {
  name = "/${terraform.workspace}/shared-libs/data-eng-utils/lambda-layer-arn"
}

################################################################################
# IAM ROLE & POLICY 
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
        Sid    = "S3Access"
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
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = [
          "arn:aws:logs:${var.aws_region}:${data.aws_caller_identity.current.account_id}:log-group:/aws/lambda/${var.project_name}-api-connector-lambda-${terraform.workspace}*"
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
# COMPACTAÇÃO AUTOMÁTICA DO CÓDIGO (.ZIP)
################################################################################

data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/src"
  output_path = "${path.module}/lambda_function_payload.zip"
}

################################################################################
# LAMBDA FUNCTION 
################################################################################

resource "aws_lambda_function" "generic_api_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  function_name = "${var.project_name}-api-connector-lambda-${terraform.workspace}"
  role          = aws_iam_role.lambda_role.arn
  handler       = "index.handler"

  runtime     = var.lambda_runtime
  timeout     = var.lambda_timeout
  memory_size = var.lambda_memory_size
  layers = [
    data.aws_ssm_parameter.data_eng_utils_layer_arn.value
  ]

  environment {
    variables = {
      ENVIRONMENT = terraform.workspace
      DEST_BUCKET = data.aws_ssm_parameter.raw_bucket_name.value
    }
  }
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