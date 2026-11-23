################################################################################
# DATA INPUT CONFIGURATION
################################################################################

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "support_bucket_name" {
  name = "/${terraform.workspace}/support-bucket/name"
}

data "aws_ssm_parameter" "raw_bucket_name" {
  name = "/${terraform.workspace}/raw-bucket/name"
}

################################################################################
# IAM ROLE & POLICY (Privilégio Mínimo)
################################################################################

resource "aws_iam_role" "glue_api_role" {
  name               = "${var.project_name}-api-glue-role-${terraform.workspace}"
  assume_role_policy = jsonencode({
    Version   = "2012-10-17"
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
  description = "Policy for API Connector Glue Job"
  policy      = jsonencode({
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
          "kms:GenerateDataKey" 
        ]
        Resource = [data.aws_ssm_parameter.kms_key_arn.value]
      },
      {
        Sid    = "CloudWatchLogs"
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = ["arn:aws:logs:*:*:/aws-glue/*"]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "glue_api_attach" {
  role       = aws_iam_role.glue_api_role.name
  policy_arn = aws_iam_policy.glue_api_policy.arn
}

################################################################################
# GLUE JOB - API CONNECTOR
################################################################################

resource "aws_glue_job" "generic_api_glue_job" {
  name         = "api-connector-glue-job-${terraform.workspace}"
  role_arn     = aws_iam_role.glue_api_role.arn
  max_capacity = var.glue_max_capacity

  command {
    script_location = "s3://${data.aws_ssm_parameter.support_bucket_name.value}/scripts/generic_api_script.py"
    python_version  = var.glue_python_version
  }

  default_arguments = {
    "--additional-python-modules" = "requests,pandas"
    "--environment"               = terraform.workspace 
  }
}