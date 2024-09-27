
# QUICKSIGHT IAM POLICY
resource "aws_iam_policy" "data_source_quicksight_policy" {
<<<<<<< HEAD
  name = "${module.workspace.organization}-quicksight-policy-${module.workspace.environment}"
=======
  name = "${var.organization_prefix}-quicksight-${module.workspace.environment}-policy"
>>>>>>> feature/visualization-layer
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
    ]
}
EOT 
}

resource "aws_iam_role" "data_source_quicksight_execution_role" {  
<<<<<<< HEAD
  name = "${module.workspace.organization}-quicksight-role-${module.workspace.environment}"
=======
  name = "${var.organization_prefix}-quicksight-${module.workspace.environment}-role"
>>>>>>> feature/visualization-layer
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"          
        Principal = {
          Service = "quicksight.amazonaws.com"
        }
      },
    ]
  })  
}

# QUICKSIGHT ATACH POLICY IN ROLE
resource "aws_iam_role_policy_attachment" "data_source_quicksight_role" {
  role       = "${aws_iam_role.data_source_quicksight_execution_role.name}"
  policy_arn = "${aws_iam_policy.data_source_quicksight_policy.arn}"
}

resource "aws_ssm_parameter" "quicksight_role_arn" {
  name      = "/${module.workspace.environment}/quicksight-role/arn"
  value     = aws_iam_role.data_source_quicksight_execution_role.arn
  type      = "String"
  overwrite = true
}