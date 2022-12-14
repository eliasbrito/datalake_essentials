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
  name        = "cleaned_bucket_policy_${module.workspace.environment}"
  path        = "/"
  description = "The ${module.workspace.organization} cleaned bucket crawler policy."
  policy      = <<EOT
{
   "Version": "2012-10-17",
    "Statement": [
        {
          "Effect": "Allow",
          "Action": [
              "s3:GetObject",
              "s3:PutObject"
          ],
          "Resource": [
            "${data.aws_ssm_parameter.cleaned_bucket_arn.value}",
            "${data.aws_ssm_parameter.cleaned_bucket_arn.value}/*"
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
  name        = "curated_bucket_policy_${module.workspace.environment}"
  path        = "/"
  description = "The ${module.workspace.organization} curated bucket crawler policy."
  policy      = <<EOT
{
   "Version": "2012-10-17",
    "Statement": [
        {
          "Effect": "Allow",
          "Action": [
              "s3:GetObject",
              "s3:PutObject"
          ],
          "Resource": [
            "${data.aws_ssm_parameter.curated_bucket_arn.value}",
            "${data.aws_ssm_parameter.curated_bucket_arn.value}/*"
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