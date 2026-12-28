#------------------------------------------------------------------------------
# Role and policy raw to cleaned
#------------------------------------------------------------------------------
resource "aws_iam_role" "role_raw_to_cleaned" {
  name = "${var.project_name}-job-raw-to-cleaned-role-${terraform.workspace}"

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

# Política oficial da AWS com permissões básicas do serviço Glue, Catálogo e CloudWatch
resource "aws_iam_role_policy_attachment" "glue_service_raw_to_cleaned" {
  role       = aws_iam_role.role_raw_to_cleaned.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"
}

resource "aws_iam_policy" "policy_raw_to_cleaned" {
  name        = "${var.project_name}-job-raw-to-cleaned-policy-${terraform.workspace}"
  path        = "/"
  description = "Política de privilégio mínimo para o Glue Job de raw para cleaned"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3ReadOnlyRaw"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:GetObjectAttributes",
          "s3:GetObjectVersion",
          "s3:ListBucket",
          "s3:ListBucketVersions"
        ]
        Resource = [
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}",
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}/*"
        ]
      },
      {
        Sid    = "S3ReadWriteCleanedAndSupport"
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:GetObjectAttributes",
          "s3:GetObjectVersion",
          "s3:ListBucket",
          "s3:ListBucketVersions",
          "s3:DeleteObject"
        ]
        Resource = [
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}",
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}/*",
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}",
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}/*"
        ]
      },
      {
        Sid    = "KMSAccess"
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:DescribeKey",
          "kms:GenerateDataKey"
        ]
        Resource = [data.aws_ssm_parameter.kms_key_arn.value]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "policy_attachment_raw_to_cleaned" {
  role       = aws_iam_role.role_raw_to_cleaned.name
  policy_arn = aws_iam_policy.policy_raw_to_cleaned.arn
}

#------------------------------------------------------------------------------
# Role and policy cleaned to curated
#------------------------------------------------------------------------------
resource "aws_iam_role" "role_cleaned_to_curated" {
  name = "${var.project_name}-job-cleaned-to-curated-role-${terraform.workspace}"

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

# Política oficial da AWS com permissões básicas do serviço Glue, Catálogo e CloudWatch
resource "aws_iam_role_policy_attachment" "glue_service_cleaned_to_curated" {
  role       = aws_iam_role.role_cleaned_to_curated.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"
}

resource "aws_iam_policy" "policy_cleaned_to_curated" {
  name        = "${var.project_name}-job-cleaned-to-curated-policy-${terraform.workspace}"
  path        = "/"
  description = "Política de privilégio mínimo para o Glue Job de cleaned para curated"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3ReadOnlyCleaned"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:GetObjectAttributes",
          "s3:GetObjectVersion",
          "s3:ListBucket",
          "s3:ListBucketVersions"
        ]
        Resource = [
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}",
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}/*"
        ]
      },
      {
        Sid    = "S3ReadWriteCuratedAndSupport"
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:GetObjectAttributes",
          "s3:GetObjectVersion",
          "s3:ListBucket",
          "s3:ListBucketVersions",
          "s3:DeleteObject"
        ]
        Resource = [
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}",
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}/*",
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_curated_bucket_name.value}",
          "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_curated_bucket_name.value}/*"
        ]
      },
      {
        Sid    = "KMSAccess"
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:DescribeKey",
          "kms:GenerateDataKey"
        ]
        Resource = [data.aws_ssm_parameter.kms_key_arn.value]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "policy_attachment_cleaned_to_curated" {
  role       = aws_iam_role.role_cleaned_to_curated.name
  policy_arn = aws_iam_policy.policy_cleaned_to_curated.arn
}