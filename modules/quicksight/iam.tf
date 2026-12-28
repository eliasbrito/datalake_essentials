################################################################################
# RASCUNHOS INTERNOS (Montagem Dinâmica da Política de Segurança)
################################################################################

locals {
  quicksight_policy_statements = concat(
    [
      {
        Sid      = "S3ListAllBuckets"
        Effect   = "Allow"
        Action   = ["s3:ListAllMyBuckets"]
        Resource = ["*"]
      },
      {
        Sid    = "S3ReadAccess"
        Effect = "Allow"
        Action = [
          "s3:ListBucket",
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:GetBucketLocation"
        ]
        Resource = [
          var.curated_bucket_arn,
          "${var.curated_bucket_arn}/*",
          var.support_bucket_arn,
          "${var.support_bucket_arn}/*"
        ]
      },
      {
        Sid    = "S3WriteAthenaOutput"
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:ListBucketMultipartUploads",
          "s3:AbortMultipartUpload"
        ]
        Resource = [
          "${var.support_bucket_arn}/${var.athena_output}-${var.aws_region}-${var.account_id}/*"
        ]
      },
      {
        Sid    = "AthenaAndGlueAccess"
        Effect = "Allow"
        Action = [
          "athena:BatchGetQueryExecution",
          "athena:GetQueryExecution",
          "athena:GetQueryResults",
          "athena:GetQueryResultsStream",
          "athena:ListQueryExecutions",
          "athena:StartQueryExecution",
          "athena:StopQueryExecution",
          "athena:ListWorkGroups",
          "athena:ListEngineVersions",
          "athena:GetWorkGroup",
          "athena:GetDataCatalog",
          "athena:GetDatabase",
          "athena:GetTableMetadata",
          "athena:ListDataCatalogs",
          "athena:ListDatabases",
          "athena:ListTableMetadata",
          "glue:GetDatabase",
          "glue:GetDatabases",
          "glue:GetTable",
          "glue:GetTables",
          "glue:GetPartitions"
        ]
        Resource = ["*"]
      }
    ],
    var.kms_key_arn != null && var.kms_key_arn != "" ? [
      {
        Sid    = "KMSAccessForDecryption"
        Effect = "Allow"
        Action = [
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
# QUICKSIGHT IAM POLICY, ROLE & ATTACHMENT 
################################################################################

resource "aws_iam_policy" "data_source_quicksight_policy" {
  name        = "${var.project_name}-quicksight-policy-${terraform.workspace}"
  path        = "/"
  description = "Política do projeto ${var.project_name} liberando acesso seguro ao S3, Athena, Glue e KMS para o QuickSight"

  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = local.quicksight_policy_statements
  })
}

resource "aws_iam_role" "data_source_quicksight_execution_role" {
  name = "${var.project_name}-quicksight-role-${terraform.workspace}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "quicksight.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "data_source_quicksight_role" {
  role       = aws_iam_role.data_source_quicksight_execution_role.name
  policy_arn = aws_iam_policy.data_source_quicksight_policy.arn
}