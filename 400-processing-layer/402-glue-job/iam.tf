######################################################################################################################
# ROLE AND POLICY RAW TO CLEANED
######################################################################################################################
resource "aws_iam_role" "role_raw_to_cleaned" {
  name               = "${module.workspace.organization}-job-raw-to-cleaned-role-${module.workspace.environment}"
  assume_role_policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "glue.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy" "policy_raw_to_cleaned" {
  name        = "${module.workspace.organization}-job-raw-to-cleaned-policy-${module.workspace.environment}"
  path        = "/"
  description = "Policy to job glue raw to cleaned"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
            "s3:GetObject",
            "s3:ListBucket"
        ],
        Effect = "Allow",
        Resource = [
            "${data.aws_ssm_parameter.ssm_param_raw_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_raw_bucket.value}/*",
            "${data.aws_ssm_parameter.ssm_param_support_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_support_bucket.value}/*"
        ]
      },
      {
        Action = [
            "s3:PutObject",
            "s3:ListBucket",
            "s3:DeleteObject"
        ],
        Effect = "Allow",
        Resource = [
            "${data.aws_ssm_parameter.ssm_param_cleaned_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_cleaned_bucket.value}/*"
        ]
      },
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
         Effect   = "Allow",
         Resource = [
            "arn:aws:logs:*:*:/aws-glue/*"
          ]
       }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "policy_attachment_raw_to_cleaned" {
  role       = "${aws_iam_role.role_raw_to_cleaned.name}"
  policy_arn = "${aws_iam_policy.policy_raw_to_cleaned.arn}"
}

######################################################################################################################
# ROLE AND POLICY CLEANED TO CURATED
######################################################################################################################
resource "aws_iam_role" "role_cleaned_to_curated" {
  name               = "${module.workspace.organization}-job-cleaned-to-curated-role-${module.workspace.environment}"
  assume_role_policy = jsonencode({
    Version          = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "glue.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy" "policy_cleaned_to_curated" {
  name        = "${module.workspace.organization}-job-cleaned-to-curated-policy-${module.workspace.environment}"
  path        = "/"
  description = "Policy to job glue cleaned to curated"
  policy      = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Action = [
            "s3:GetObject",
            "s3:ListBucket"
        ],
        Effect = "Allow",
        Resource = [
            "${data.aws_ssm_parameter.ssm_param_cleaned_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_cleaned_bucket.value}/*",
            "${data.aws_ssm_parameter.ssm_param_support_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_support_bucket.value}/*"
        ]
      },
      {
        Action = [
            "s3:PutObject",
            "s3:ListBucket",
            "s3:GetObject",
            "s3:DeleteObject"
        ],
        Effect = "Allow",
        Resource = [
            "${data.aws_ssm_parameter.ssm_param_curated_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_curated_bucket.value}/*",
            "${data.aws_ssm_parameter.ssm_param_support_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_support_bucket.value}/*"
        ]
      },
      {
        Action = [
            "s3:GetBucketLocation"
        ],
        Effect = "Allow",
        Resource = [
          "arn:aws:s3:::*"
        ]
      },
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
         Effect   = "Allow",
         Resource = [
            "arn:aws:logs:*:*:/aws-glue/*"
          ]
       },
       {
        Effect = "Allow",
        Action = [
            "glue:CreateTable",
            "glue:GetTable",
            "glue:UpdateTable",
            "glue:GetDatabase",
            "glue:GetTables",
        ],
        Resource = [
            "arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:database/${data.aws_ssm_parameter.ssm_param_curated_database_name.value}",
            "arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:catalog",
            "arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:table/${data.aws_ssm_parameter.ssm_param_curated_database_name.value}/<table_name>"
        ]
      },
      {
      "Effect": "Allow",
      "Action": [
        "lakeformation:GetDataAccess"
      ],
      "Resource": "*"
      },
      {
        "Effect": "Allow",
        "Action": [
            "athena:StartQueryExecution",
            "athena:GetQueryExecution",
            "athena:GetQueryResults"
        ],
        "Resource": [
            "arn:aws:athena:${var.aws_region}:${data.aws_caller_identity.current.account_id}:workgroup/*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "policy_attachment_cleaned_to_curated" {
  role       = "${aws_iam_role.role_cleaned_to_curated.name}"
  policy_arn = "${aws_iam_policy.policy_cleaned_to_curated.arn}"
}


