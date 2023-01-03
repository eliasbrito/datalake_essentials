
# QUICKSIGHT IAM POLICY
resource "aws_iam_policy" "data_source_quicksight_policy" {
  name_prefix = "${var.organization_prefix}-quicksight-${module.workspace.environment}-policy"
  path        = "/"
  description = "The ${var.organization_prefix} policy to allow s3 and Athena to quicksight"  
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
                "${data.aws_ssm_parameter.ssm_param_support_bucket_arn.value}"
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
                "${data.aws_ssm_parameter.ssm_param_support_bucket_arn.value}/*"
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
                "${data.aws_ssm_parameter.ssm_param_support_bucket_arn.value}"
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
                "athena:ListTableMetadata"
            ],
            "Resource": [
                "*"
            ]
        },
        {
            "Effect": "Allow",
            "Action": [
                "s3:PutObject",              
                "s3:GetObject",
                "s3:ListBucket"
            ],
            "Resource": [
                "${data.aws_ssm_parameter.ssm_param_curated_bucket_arn.value}/*",                
                "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}/${var.athena_output}/*"
            ]
        }
    ]
}
EOT 
}

# QUICKSIGHT ATACH POLICY IN ROLE
resource "aws_iam_role_policy_attachment" "data_source_quicksight_role" {
  role       = "${var.role_quicksight}"
  policy_arn = aws_iam_policy.data_source_quicksight_policy.arn
}

resource "aws_ssm_parameter" "quicksight_role_arn" {
  name      = "/${module.workspace.environment}/quicksight-role/arn"
  value     = "arn:aws:iam::${var.account_id}:role/service-role/${var.role_quicksight}"
  type      = "String"
  overwrite = true
}