################################################################################
# RASCUNHOS INTERNOS (Montagem Dinâmica da Política de Segurança)
################################################################################

locals {
  s3_resources = flatten([
    for arn in values(var.buckets_to_register) : [arn, "${arn}/*"]
  ])

  policy_statements = concat(
    length(local.s3_resources) > 0 ? [
      {
        Sid    = "S3Access"
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:DeleteObject",
          "s3:ListBucket",
          "s3:ListBucketMultipartUploads",
          "s3:AbortMultipartUpload"
        ]
        Resource = local.s3_resources
      }
    ] : [],
    var.kms_key_arn != null && var.kms_key_arn != "" ? [
      {
        Sid    = "KMSAccess"
        Effect = "Allow"
        Action = [
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:GenerateDataKey",
          "kms:DescribeKey"
        ]
        Resource = [var.kms_key_arn]
      }
    ] : []
  )
}

################################################################################
# LAKEFORMATION IAM ROLE & POLICY 
################################################################################

resource "aws_iam_role" "lakeformation_role" {
  name = "${var.project_name}-lakeformation-role-${terraform.workspace}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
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
  count = length(local.policy_statements) > 0 ? 1 : 0
  name  = "${var.project_name}-lakeformation-s3-access-${terraform.workspace}"
  role  = aws_iam_role.lakeformation_role.id

  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = local.policy_statements
  })
}