######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "ssm_param_support_bucket" {
  name = "/${module.workspace.environment}/4support-bucket/arn"
}

data "aws_ssm_parameter" "ssm_param_support_bucket_name" {
  name = "/${module.workspace.environment}/4support-bucket/name"
}

data "aws_ssm_parameter" "ssm_param_bronze_bucket" {
  name = "/${module.workspace.environment}/1bronze-bucket/arn"
}

data "aws_ssm_parameter" "ssm_param_bronze_bucket_name" {
  name = "/${module.workspace.environment}/1bronze-bucket/name"
}

data "aws_ssm_parameter" "ssm_param_landing_bucket" {
  name = "/${module.workspace.environment}/0landing-bucket/arn"
}

data "aws_ssm_parameter" "ssm_param_landing_bucket_name" {
  name = "/${module.workspace.environment}/0landing-bucket/name"
}

data "aws_ssm_parameter" "ssm_param_silver_bucket" {
  name = "/${module.workspace.environment}/2silver-bucket/arn"
}

data "aws_ssm_parameter" "ssm_param_silver_bucket_name" {
  name = "/${module.workspace.environment}/2silver-bucket/name"
}

data "aws_ssm_parameter" "ssm_param_gold_bucket" {
  name = "/${module.workspace.environment}/3gold-bucket/arn"
}

data "aws_ssm_parameter" "ssm_param_gold_bucket_name" {
  name = "/${module.workspace.environment}/3gold-bucket/name"
}


resource "aws_iam_user" "openmetadata_user" {
  name = "${var.iam_user}-${module.workspace.environment}"

  tags = { Name = "${var.iam_user}-${module.workspace.environment}" }
}

resource "aws_iam_policy" "openmetadata_policy" {
  name        = "openmetadata-ingestion-policy-${module.workspace.environment}"
  description = "Policy for OpenMetadata ingestion jobs"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "athena:BatchGetNamedQuery",
          "athena:BatchGetQueryExecution",
          "athena:GetCatalogs",
          "athena:GetExecutionEngine",
          "athena:GetExecutionEngines",
          "athena:GetNamedQuery",
          "athena:GetNamespace",
          "athena:GetQueryExecution",
          "athena:GetQueryResults",
          "athena:GetQueryRuntimeStatistics",
          "athena:GetTableMetadata",
          "athena:GetWorkGroup",
          "athena:ListDatabases",
          "athena:ListEngineVersions",
          "athena:ListNamedQueries",
          "athena:ListQueryExecutions",
          "athena:ListTableMetadata",
          "athena:ListTagsForResource",
          "athena:StartQueryExecution",
          "athena:StopQueryExecution"
        ]
        Resource = "*"
      },
      {
        Action = [
          "s3:ListBucket",
          "s3:GetObject"
        ],
        Effect = "Allow",
        Resource = [
          "${data.aws_ssm_parameter.ssm_param_landing_bucket.value}",
          "${data.aws_ssm_parameter.ssm_param_landing_bucket.value}/*",
          "${data.aws_ssm_parameter.ssm_param_bronze_bucket.value}",
          "${data.aws_ssm_parameter.ssm_param_bronze_bucket.value}/*",
          "${data.aws_ssm_parameter.ssm_param_silver_bucket.value}",
          "${data.aws_ssm_parameter.ssm_param_silver_bucket.value}/*",
          "${data.aws_ssm_parameter.ssm_param_gold_bucket.value}",
          "${data.aws_ssm_parameter.ssm_param_gold_bucket.value}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket",
          "s3:GetObject",
          "s3:GetBucketLocation",
          "s3:PutObject"
        ]
        Resource = [
          "${data.aws_ssm_parameter.ssm_param_support_bucket.value}",
          "${data.aws_ssm_parameter.ssm_param_support_bucket.value}/*",
        ]
      },
			{
        Effect = "Allow",
        Action = [
          "glue:GetTable",
          "glue:GetTables",
          "glue:GetTableVersion",
          "glue:GetTableVersions",
          "glue:CreateTable",
          "glue:DeleteColumnStatisticsForTable",
          "glue:DeleteTable",
          "glue:DeleteTableVersion",
          "glue:GetColumnStatisticsForTable",
          "glue:SearchTables",
          "glue:UpdateColumnStatisticsForTable",
          "glue:UpdateTable",
          "glue:GetDatabase",
          "glue:GetDatabases",
          "lakeformation:GetResourceLFTags",
          "glue:GetPartitions"
        ],
        Resource = [
          "arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:catalog",
          "arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:database/*",
          "arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:table/*/*"
        ]
			}
    ]
  })
}

resource "aws_iam_user_policy_attachment" "user_policy_attachment" {
  user       = aws_iam_user.openmetadata_user.name
  policy_arn = aws_iam_policy.openmetadata_policy.arn
}

resource "aws_iam_access_key" "openmetadata_access_key" {
  user    = aws_iam_user.openmetadata_user.name
  pgp_key = null
}

resource "aws_secretsmanager_secret" "iam_user_access_keys" {
  name        = "${module.workspace.organization}-openmetadata-ingestion-access-keys-${module.workspace.environment}"
  description = "IAM user ingestion OpenMetadata credentials"
  tags = {
    Name = "${module.workspace.organization}-openmetadata-ingestion-access-keys-${module.workspace.environment}"
  }
}

resource "aws_secretsmanager_secret_version" "iam_user_access_keys_version" {
  secret_id = aws_secretsmanager_secret.iam_user_access_keys.id
  secret_string = jsonencode({
    access_key = aws_iam_access_key.openmetadata_access_key.id
    secret_key = aws_iam_access_key.openmetadata_access_key.secret
  })
}
