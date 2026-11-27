################################################################################
# DATA INPUT CONFIGURATION
################################################################################

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "cleaned_bucket_arn" {
  name = "/${terraform.workspace}/cleaned-bucket/arn"
}

data "aws_ssm_parameter" "cleaned_bucket_name" {
  name = "/${terraform.workspace}/cleaned-bucket/name"
}

data "aws_ssm_parameter" "curated_bucket_arn" {
  name = "/${terraform.workspace}/curated-bucket/arn"
}

data "aws_ssm_parameter" "curated_bucket_name" {
  name = "/${terraform.workspace}/curated-bucket/name"
}

################################################################################
# CLEANED CRAWLER ROLE/POLICY
################################################################################

resource "aws_iam_role" "cleaned_crawler_role" {
  name = "crawler-${var.cleaned_crawler_name}-role-${terraform.workspace}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "glue.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "cleaned_crawler_policy" {
  name        = "crawler-${var.cleaned_crawler_name}-policy-${terraform.workspace}"
  path        = "/"
  description = "The ${var.project_name} cleaned bucket crawler policy."

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3Access"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket",
          "s3:PutObject"
        ]
        Resource = [
          data.aws_ssm_parameter.cleaned_bucket_arn.value, 
          "${data.aws_ssm_parameter.cleaned_bucket_arn.value}/*"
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
        Effect = "Allow"
        Action = [
          "glue:*",
          "s3:GetBucketLocation",
          "s3:ListBucket",
          "s3:ListAllMyBuckets",
          "s3:GetBucketAcl",
          "iam:ListRolePolicies",
          "iam:GetRole",
          "iam:GetRolePolicy",
          "cloudwatch:PutMetricData"
        ]
        Resource = ["*"]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:CreateBucket"
        ]
        Resource = ["arn:aws:s3:::aws-glue-*"]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = [
          "arn:aws:s3:::aws-glue-*/*",
          "arn:aws:s3:::*/*aws-glue-*/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject"
        ]
        Resource = [
          "arn:aws:s3:::crawler-public*",
          "arn:aws:s3:::aws-glue-*"
        ]
      },
      {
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

resource "aws_iam_role_policy_attachment" "cleaned_crawler_policy_attachment" {
  role       = aws_iam_role.cleaned_crawler_role.name
  policy_arn = aws_iam_policy.cleaned_crawler_policy.arn
}

################################################################################
# CURATED CRAWLER ROLE/POLICY
################################################################################

resource "aws_iam_role" "curated_crawler_role" {
  name = "crawler-${var.curated_crawler_name}-role-${terraform.workspace}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "glue.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "curated_crawler_policy" {
  name        = "crawler-${var.curated_crawler_name}-policy-${terraform.workspace}"
  path        = "/"
  description = "The ${var.project_name} curated bucket crawler policy."

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3Access"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket",
          "s3:PutObject"
        ]
        Resource = [
          data.aws_ssm_parameter.curated_bucket_arn.value,
          "${data.aws_ssm_parameter.curated_bucket_arn.value}/*"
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
        Effect = "Allow"
        Action = [
          "glue:*",
          "s3:GetBucketLocation",
          "s3:ListBucket",
          "s3:ListAllMyBuckets",
          "s3:GetBucketAcl",
          "iam:ListRolePolicies",
          "iam:GetRole",
          "iam:GetRolePolicy",
          "cloudwatch:PutMetricData"
        ]
        Resource = ["*"]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:CreateBucket"
        ]
        Resource = ["arn:aws:s3:::aws-glue-*"]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = [
          "arn:aws:s3:::aws-glue-*/*",
          "arn:aws:s3:::*/*aws-glue-*/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject"
        ]
        Resource = [
          "arn:aws:s3:::crawler-public*",
          "arn:aws:s3:::aws-glue-*"
        ]
      },
      {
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

resource "aws_iam_role_policy_attachment" "curated_crawler_policy_attachment" {
  role       = aws_iam_role.curated_crawler_role.name
  policy_arn = aws_iam_policy.curated_crawler_policy.arn
}

################################################################################
# GLUE DATABASES
################################################################################

resource "aws_glue_catalog_database" "cleaned" {
  name = var.cleaned_crawler_database_name 
}

resource "aws_glue_catalog_database" "curated" {
  name = var.curated_crawler_database_name 
}

################################################################################
# GLUE CRAWLERS
################################################################################

# CLEANED CRAWLER
resource "aws_glue_crawler" "cleaned" {
  database_name = aws_glue_catalog_database.cleaned.name
  name          = "crawler-${var.cleaned_crawler_name}-${terraform.workspace}"
  role          = aws_iam_role.cleaned_crawler_role.arn
  table_prefix  = var.cleaned_crawler_table_prefix

  s3_target {
    path = "s3://${data.aws_ssm_parameter.cleaned_bucket_name.value}/" 
  }

  tags = {
    Layer       = "300-processing-layer"
    Environment = terraform.workspace
  }
}

resource "aws_glue_crawler" "curated" {
  database_name = aws_glue_catalog_database.curated.name
  name          = "crawler-${var.curated_crawler_name}-${terraform.workspace}"
  role          = aws_iam_role.curated_crawler_role.arn
  table_prefix  = var.curated_crawler_table_prefix

  s3_target {
    path = "s3://${data.aws_ssm_parameter.curated_bucket_name.value}/"
  }

  tags = {
    Layer       = "300-processing-layer"
    Environment = terraform.workspace
  }
}

################################################################################
# PARAMETER STORE OUTPUTS (Para o Step Functions)
################################################################################

resource "aws_ssm_parameter" "cleaned_crawler_name" {
  name      = "/${terraform.workspace}/cleaned-crawler/name"
  type      = "String"
  overwrite = true
  value     = aws_glue_crawler.cleaned.name
}

resource "aws_ssm_parameter" "cleaned_crawler_arn" {
  name      = "/${terraform.workspace}/cleaned-crawler/arn"
  type      = "String"
  overwrite = true
  value     = aws_glue_crawler.cleaned.arn
}

resource "aws_ssm_parameter" "curated_crawler_name" {
  name      = "/${terraform.workspace}/curated-crawler/name"
  type      = "String"
  overwrite = true
  value     = aws_glue_crawler.curated.name
}

resource "aws_ssm_parameter" "curated_crawler_arn" {
  name      = "/${terraform.workspace}/curated-crawler/arn"
  type      = "String"
  overwrite = true
  value     = aws_glue_crawler.curated.arn
}

resource "aws_ssm_parameter" "curated_database_name" {
  name      = "/${terraform.workspace}/curated-database/name"
  type      = "String"
  overwrite = true
  value     = aws_glue_catalog_database.curated.name
}

resource "aws_ssm_parameter" "cleaned_crawler_role_arn" {
  name      = "/${terraform.workspace}/cleaned-crawler-role/arn"
  type      = "String"
  overwrite = true
  value     = aws_iam_role.cleaned_crawler_role.arn
}

resource "aws_ssm_parameter" "curated_crawler_role_arn" {
  name      = "/${terraform.workspace}/curated-crawler-role/arn"
  type      = "String"
  overwrite = true
  value     = aws_iam_role.curated_crawler_role.arn
}

resource "aws_ssm_parameter" "cleaned_database_name" {
  name      = "/${terraform.workspace}/cleaned-database/name"
  type      = "String"
  overwrite = true
  value     = aws_glue_catalog_database.cleaned.name
}