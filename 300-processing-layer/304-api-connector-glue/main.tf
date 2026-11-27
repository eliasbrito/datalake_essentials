################################################################################
# DATA INPUT CONFIGURATION 
################################################################################

data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "support_bucket_name" {
  name = "/${terraform.workspace}/support-bucket/name"
}

data "aws_ssm_parameter" "raw_bucket_name" {
  name = "/${terraform.workspace}/raw-bucket/name"
}

data "aws_ssm_parameter" "data_eng_utils_s3_uri" {
  name = "/${terraform.workspace}/shared-libs/data-eng-utils/s3-uri"
}

################################################################################
# IAM ROLE & POLICY 
################################################################################

resource "aws_iam_role" "glue_api_role" {
  name = "${var.project_name}-api-glue-role-${terraform.workspace}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "glue.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "glue_api_policy" {
  name        = "${var.project_name}-api-glue-policy-${terraform.workspace}"
  description = "Política de permissões mínimas para o Conector de API em AWS Glue"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3Access"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:ListBucket"
        ]
        Resource = [
          "arn:aws:s3:::${data.aws_ssm_parameter.support_bucket_name.value}",
          "arn:aws:s3:::${data.aws_ssm_parameter.support_bucket_name.value}/*",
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
          "arn:aws:logs:${var.aws_region}:${data.aws_caller_identity.current.account_id}:log-group:/aws-glue/*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "glue_api_attach" {
  role       = aws_iam_role.glue_api_role.name
  policy_arn = aws_iam_policy.glue_api_policy.arn
}

################################################################################
# GLUE SECURITY CONFIGURATION 
################################################################################

resource "aws_glue_security_configuration" "api_glue_sec_config" {
  name = "${var.project_name}-api-glue-sec-config-${terraform.workspace}"

  encryption_configuration {
    cloudwatch_encryption {
      cloudwatch_encryption_mode = "DISABLED"
    }

    job_bookmarks_encryption {
      job_bookmarks_encryption_mode = "DISABLED"
    }

    s3_encryption {
      kms_key_arn        = data.aws_ssm_parameter.kms_key_arn.value
      s3_encryption_mode = "SSE-KMS"
    }
  }
}

################################################################################
# GLUE JOB - API CONNECTOR 
################################################################################

resource "aws_glue_job" "generic_api_glue_job" {
  name                   = "${var.project_name}-api-connector-glue-${terraform.workspace}"
  role_arn               = aws_iam_role.glue_api_role.arn
  max_capacity           = var.glue_max_capacity
  timeout                = var.glue_timeout
  security_configuration = aws_glue_security_configuration.api_glue_sec_config.name

  command {
    name            = "pythonshell"
    script_location = "s3://${data.aws_ssm_parameter.support_bucket_name.value}/scripts/generic_api_script.py"
    python_version  = var.glue_python_version
  }

  default_arguments = {
    "--additional-python-modules" = "requests,pandas"
    "--extra-py-files"            = data.aws_ssm_parameter.data_eng_utils_s3_uri.value
    "--environment"               = terraform.workspace
    "--raw_bucket_name"           = data.aws_ssm_parameter.raw_bucket_name.value
  }
}

################################################################################
# PARAMETER STORE OUTPUTS 
################################################################################

resource "aws_ssm_parameter" "api_glue_job_name" {
  name      = "/${terraform.workspace}/api-connector-glue/name"
  type      = "String"
  overwrite = true
  value     = aws_glue_job.generic_api_glue_job.name
}

resource "aws_ssm_parameter" "api_glue_role_arn" {
  name      = "/${terraform.workspace}/api-connector-glue/role-arn"
  type      = "String"
  overwrite = true
  value     = aws_iam_role.glue_api_role.arn
}