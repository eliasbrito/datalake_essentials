# ######################################################################################################################
# # LAKEFORMATION IAM ROLE
# ######################################################################################################################
resource "aws_iam_role" "lakeformation_role" {
  name = "${module.workspace.organization}-lakeformation-role-${module.workspace.environment}"
  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "lakeformation.amazonaws.com"
        }
      },
    ]
  })
}
# ######################################################################################################################
# # LAKEFORMATION IAM ROLE S3 ACCESS POLICY
# ######################################################################################################################

resource "aws_iam_role_policy" "lakeformation_s3_data_access" {
  name = "lakeformation_s3_data_access"
  role = aws_iam_role.lakeformation_role.id

  policy      = <<EOT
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
}

resource "aws_ssm_parameter" "lakeformation_role_arn" {
  name      = "/${module.workspace.environment}/lakeformation-role/arn"
  value     = aws_iam_role.lakeformation_role.arn
  type      = "String"
  overwrite = true
}