# ######################################################################################################################
# # CLEANED CRAWLER ROLE/POLICY
# ######################################################################################################################
resource "aws_iam_role" "cleaned_crawler_role" {
  name = "${var.cleaned_crawler_name}_role_${module.workspace.environment}"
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
      },
    ]
  })
}

resource "aws_iam_policy" "cleaned_crawler_policy" {
  name        = "${var.cleaned_crawler_name}_policy_${module.workspace.environment}"
  path        = "/"
  description = "The ${module.workspace.organization} cleaned bucket crawler policy."
  policy      = <<EOT
{
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid": "",
        "Action": [
          "s3:GetObject",
          "s3:ListBucket",
          "s3:PutObject"
        ],
        "Effect": "Allow",
        "Resource": [
            "${data.aws_ssm_parameter.cleaned_bucket_arn.value}",
            "${data.aws_ssm_parameter.cleaned_bucket_arn.value}/*"
        ]
      },
      {
        "Effect": "Allow",
        "Action": [
            "glue:*",
            "s3:GetBucketLocation",
            "s3:ListBucket",
            "s3:ListAllMyBuckets",
            "s3:GetBucketAcl",
            "iam:ListRolePolicies",
            "iam:GetRole",
            "iam:GetRolePolicy",
            "cloudwatch:PutMetricData"
        ],
        "Resource": [
            "*"
        ]
    },
    {
        "Effect": "Allow",
        "Action": [
            "s3:CreateBucket"
        ],
        "Resource": [
            "arn:aws:s3:::aws-glue-*"
        ]
    },
    {
        "Effect": "Allow",
        "Action": [
            "s3:GetObject",
            "s3:PutObject",
            "s3:DeleteObject"
        ],
        "Resource": [
            "arn:aws:s3:::aws-glue-*/*",
            "arn:aws:s3:::*/*aws-glue-*/*"
        ]
    },
    {
        "Effect": "Allow",
        "Action": [
            "s3:GetObject"
        ],
        "Resource": [
            "arn:aws:s3:::crawler-public*",
            "arn:aws:s3:::aws-glue-*"
        ]
    },
    {
        "Effect": "Allow",
        "Action": [
            "logs:CreateLogGroup",
            "logs:CreateLogStream",
            "logs:PutLogEvents"
        ],
        "Resource": [
            "arn:aws:logs:*:*:/aws-glue/*"
        ]
    }
  ]
}
EOT
}

resource "aws_iam_role_policy_attachment" "cleaned_crawler_policy_attachment" {
  role       = aws_iam_role.cleaned_crawler_role.name
  policy_arn = aws_iam_policy.cleaned_crawler_policy.arn
}

resource "aws_ssm_parameter" "cleaned_crawler_role_arn" {
  name  = "/${module.workspace.environment}/cleaned-crawler-role/arn"
  type  = "String"
  value = aws_iam_role.cleaned_crawler_role.arn
}

# ######################################################################################################################
# # CURATED CRAWLER ROLE/POLICY
# ######################################################################################################################
resource "aws_iam_role" "curated_crawler_role" {
  name = "${var.curated_crawler_name}_role_${module.workspace.environment}"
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
      },
    ]
  })
}

resource "aws_iam_policy" "curated_crawler_policy" {
  name        = "${var.curated_crawler_name}_policy_${module.workspace.environment}"
  path        = "/"
  description = "The ${module.workspace.organization} curated bucket crawler policy."
  policy      = <<EOT
{
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid": "",
        "Action": [
          "s3:GetObject",
          "s3:ListBucket",
          "s3:PutObject"
        ],
        "Effect": "Allow",
        "Resource": [
            "${data.aws_ssm_parameter.curated_bucket_arn.value}",
            "${data.aws_ssm_parameter.curated_bucket_arn.value}/*"
        ]
      },
      {
        "Effect": "Allow",
        "Action": [
            "glue:*",
            "s3:GetBucketLocation",
            "s3:ListBucket",
            "s3:ListAllMyBuckets",
            "s3:GetBucketAcl",
            "iam:ListRolePolicies",
            "iam:GetRole",
            "iam:GetRolePolicy",
            "cloudwatch:PutMetricData"
        ],
        "Resource": [
            "*"
        ]
    },
    {
        "Effect": "Allow",
        "Action": [
            "s3:CreateBucket"
        ],
        "Resource": [
            "arn:aws:s3:::aws-glue-*"
        ]
    },
    {
        "Effect": "Allow",
        "Action": [
            "s3:GetObject",
            "s3:PutObject",
            "s3:DeleteObject"
        ],
        "Resource": [
            "arn:aws:s3:::aws-glue-*/*",
            "arn:aws:s3:::*/*aws-glue-*/*"
        ]
    },
    {
        "Effect": "Allow",
        "Action": [
            "s3:GetObject"
        ],
        "Resource": [
            "arn:aws:s3:::crawler-public*",
            "arn:aws:s3:::aws-glue-*"
        ]
    },
    {
        "Effect": "Allow",
        "Action": [
            "logs:CreateLogGroup",
            "logs:CreateLogStream",
            "logs:PutLogEvents"
        ],
        "Resource": [
            "arn:aws:logs:*:*:/aws-glue/*"
        ]
    }
  ]
}
EOT
}

resource "aws_iam_role_policy_attachment" "curated_crawler_policy_attachment" {
  role       = aws_iam_role.curated_crawler_role.name
  policy_arn = aws_iam_policy.curated_crawler_policy.arn
}

resource "aws_ssm_parameter" "curated_crawler_role_arn" {
  name  = "/${module.workspace.environment}/curated-crawler-role/arn"
  type  = "String"
  value = aws_iam_role.curated_crawler_role.arn
}