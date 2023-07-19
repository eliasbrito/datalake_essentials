resource "aws_iam_role" "consumer_crawler_role" {
  name = "${var.consumer_crawler_name}-role-${module.workspace.environment}"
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

resource "aws_iam_policy" "consumer_crawler_policy" {
  name        = "${var.consumer_crawler_name}-policy-${module.workspace.environment}"
  path        = "/"
  description = "The ${module.workspace.organization} consumer bucket crawler policy."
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
            "${var.consumer_bucket_arn}",
            "${var.consumer_bucket_arn}/*"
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

resource "aws_iam_role_policy_attachment" "consumer_crawler_policy_attachment" {
  role       = aws_iam_role.consumer_crawler_role.name
  policy_arn = aws_iam_policy.consumer_crawler_policy.arn
}