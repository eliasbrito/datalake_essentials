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