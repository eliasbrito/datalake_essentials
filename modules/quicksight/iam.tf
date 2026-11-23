# QUICKSIGHT IAM POLICY
resource "aws_iam_policy" "data_source_quicksight_policy" {
<<<<<<< HEAD
  name        = "${var.project_name}-quicksight-policy-${terraform.workspace}"
  path        = "/"
  description = "The ${var.project_name} policy to allow s3, Athena and KMS to quicksight"  
  
  # Usando a sintaxe jsonencode (muito mais segura que o HEREDOC <<EOT antigo)
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3ReadAccess"
        Effect = "Allow"
        Action = [
          "s3:ListAllMyBuckets",
          "s3:ListBucket",
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:GetBucketLocation"
        ]
        Resource = [
          "arn:aws:s3:::*", # Necessário para listar, mas a leitura é restrita abaixo
          data.aws_ssm_parameter.ssm_param_curated_bucket_arn.value,
          "${data.aws_ssm_parameter.ssm_param_curated_bucket_arn.value}/*",
          data.aws_ssm_parameter.ssm_param_support_bucket_arn.value,
          "${data.aws_ssm_parameter.ssm_param_support_bucket_arn.value}/*"
        ]
      },
      {
        Sid    = "S3WriteAthenaOutput"
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:ListBucketMultipartUploads"
        ]
        Resource = [
          "${data.aws_ssm_parameter.ssm_param_support_bucket_arn.value}/${var.athena_output}/*"
        ]
      },
      {
        Sid    = "KMSAccessForDecryption" # 🎯 AQUI ESTÁ A MÁGICA DA SEGURANÇA!
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:GenerateDataKey"
        ]
        Resource = [data.aws_ssm_parameter.kms_key_arn.value]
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
=======
  name        = "${var.organization_prefix}-quicksight-${module.workspace.environment}-policy"
  path        = "/"
  description = "The ${module.workspace.organization} policy to allow s3 and Athena to quicksight"
  policy      = <<EOT
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": "s3:ListAllMyBuckets",
            "Resource": "arn:aws:s3:::*"
        },
        {
            "Action": [
                "s3:ListBucket"
            ],
            "Effect": "Allow",
            "Resource": [
                "${data.aws_ssm_parameter.ssm_param_curated_bucket_arn.value}",
                "${data.aws_ssm_parameter.ssm_param_support_bucket_arn.value}",
                "arn:aws:s3:::dataset-datalakefoundation",
                "*"
            ]
        },
        {
            "Action": [
                "s3:GetObject",
                "s3:GetObjectVersion"
            ],
            "Effect": "Allow",
            "Resource": [
                "${data.aws_ssm_parameter.ssm_param_curated_bucket_arn.value}/*",
                "${data.aws_ssm_parameter.ssm_param_support_bucket_arn.value}/*",
                "arn:aws:s3:::dataset-datalakefoundation/*",
                "*"
            ]
        },
        {
            "Action": [
                "s3:ListBucketMultipartUploads",
                "s3:GetBucketLocation"
            ],
            "Effect": "Allow",
            "Resource": [
                "${data.aws_ssm_parameter.ssm_param_curated_bucket_arn.value}",
                "${data.aws_ssm_parameter.ssm_param_support_bucket_arn.value}",
                "arn:aws:s3:::dataset-datalakefoundation",
                "*"
            ]
        },
        {
            "Effect": "Allow",
            "Action": [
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
                "athena:*"
            ],
            "Resource": [
                "*"
            ]
        },
         {
            "Effect": "Allow",
            "Action": [
                "glue:*"
            ],
            "Resource": "*"
        },
        {
            "Sid": "Stmt1673271480502",
            "Action": [
              "lakeformation:GetDataAccess"
            ],
            "Effect": "Allow",
            "Resource": "*"
        },
        {
            "Effect": "Allow",
            "Action": [
                "s3:PutObject",              
                "s3:GetObject",
                "s3:ListBucket",
                "s3:*"
            ],
            "Resource": [
                "${data.aws_ssm_parameter.ssm_param_curated_bucket_arn.value}/*",                
                "${data.aws_ssm_parameter.ssm_param_support_bucket_arn.value}/${var.athena_output}/*",
                "arn:aws:s3:::dataset-datalakefoundation/*",
                "*"
            ]
        }
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
    ]
  })
}

<<<<<<< HEAD
resource "aws_iam_role" "data_source_quicksight_execution_role" {  
  name               = "${var.project_name}-quicksight-role-${terraform.workspace}"
=======
resource "aws_iam_role" "data_source_quicksight_execution_role" {
  name = "${var.organization_prefix}-quicksight-${module.workspace.environment}-role"
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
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

# QUICKSIGHT ATTACH POLICY IN ROLE
resource "aws_iam_role_policy_attachment" "data_source_quicksight_role" {
  role       = aws_iam_role.data_source_quicksight_execution_role.name
  policy_arn = aws_iam_policy.data_source_quicksight_policy.arn
}

resource "aws_ssm_parameter" "quicksight_role_arn" {
<<<<<<< HEAD
  name      = "/${terraform.workspace}/quicksight-role/arn"
  value     = aws_iam_role.data_source_quicksight_execution_role.arn
  type      = "String"
  overwrite = true
=======
  name  = "/${module.workspace.environment}/quicksight-role/arn"
  value = aws_iam_role.data_source_quicksight_execution_role.arn
  type  = "String"
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
}