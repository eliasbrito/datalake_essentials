################################################################################
# LAKEFORMATION IAM ROLE & POLICIES
################################################################################

resource "aws_iam_role" "lakeformation_role" {
  name               = "${var.project_name}-lakeformation-role-${terraform.workspace}"
  assume_role_policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lakeformation.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy" "lakeformation_s3_data_access" {
  name = "lakeformation_s3_data_access"
  role = aws_iam_role.lakeformation_role.id

<<<<<<< HEAD
  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Sid    = "S3Access"
        Effect = "Allow"
        Action = [
          "s3:DeleteObject",
          "s3:GetObject",
          "s3:ListBucket",
          "s3:PutObject"
        ]
        Resource = [             
          data.aws_ssm_parameter.support_bucket_arn.value,       
          "${data.aws_ssm_parameter.support_bucket_arn.value}/*",
          data.aws_ssm_parameter.raw_bucket_arn.value,       
          "${data.aws_ssm_parameter.raw_bucket_arn.value}/*",
          data.aws_ssm_parameter.cleaned_bucket_arn.value,       
          "${data.aws_ssm_parameter.cleaned_bucket_arn.value}/*",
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
      }
    ]
  })
=======
  policy = <<EOT
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "Stmt1671033881735",
      "Action": [
        "s3:DeleteObject",
        "s3:GetObject",
        "s3:ListBucket",
        "s3:PutObject"
      ],
      "Effect": "Allow",
       "Resource":[             
       "${data.aws_ssm_parameter.support_bucket_arn.value}",       
       "${data.aws_ssm_parameter.support_bucket_arn.value}/*",
       "${data.aws_ssm_parameter.raw_bucket_arn.value}",       
       "${data.aws_ssm_parameter.raw_bucket_arn.value}/*",
       "${data.aws_ssm_parameter.cleaned_bucket_arn.value}",       
       "${data.aws_ssm_parameter.cleaned_bucket_arn.value}/*",
       "${data.aws_ssm_parameter.curated_bucket_arn.value}",
       "${data.aws_ssm_parameter.curated_bucket_arn.value}/*"
       ]
    }
  ]
}
EOT
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
}

resource "aws_ssm_parameter" "lakeformation_role_arn" {
  name      = "/${terraform.workspace}/lakeformation-role/arn"
  value     = aws_iam_role.lakeformation_role.arn
  type      = "String"
  overwrite = true
}