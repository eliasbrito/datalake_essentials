# =============================================================================
# =============================== INGESTION LAMBDA ============================
# =============================================================================
resource "aws_iam_role" "iam_role_extraction_lambda" {
  name = "${module.workspace.organization}-lambda-extraction-${module.workspace.environment}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy" "iam_policy_extraction_lambda" {
  name   = "${module.workspace.organization}-lambda-extraction-${module.workspace.environment}-policy"
  policy = <<EOF
{
	"Version": "2012-10-17",
	"Statement": [
		{
			"Effect": "Allow",
			"Action": [
				"logs:CreateLogStream",
				"logs:CreateLogGroup",
				"logs:PutLogEvents",
				"logs:GetLogEvents",
				"logs:GetLogRecord",
				"logs:GetLogGroupFields",
				"logs:GetQueryResults"
			],
			"Resource": [
				"*"
			]
		},
		{
			"Effect": "Allow",
			"Action": [						
				"s3:ListBucket",
				"s3:PutObject"
				
			],
			"Resource": [
				"${data.aws_ssm_parameter.ssm_param_raw_bucket_arn.value}",
				"${data.aws_ssm_parameter.ssm_param_raw_bucket_arn.value}/*"
			]
		},
		{
			"Effect": "Allow",
			"Action":  [
				"ec2:DescribeNetworkInterfaces",
				"ec2:CreateNetworkInterface",			
				"ec2:AttachNetworkInterface",
				"ec2:DeleteNetworkInterface"
      			],
			"Resource": [
				"*"
			]
		},
		{
			"Effect": "Allow",
			"Action": [						
				"dynamodb:UpdateItem",
        "dynamodb:GetItem"
			],
			"Resource": [
				"${data.aws_ssm_parameter.dynamodb_config_ingestion_tables_arn.value}"
			]
		},
		{
			"Effect": "Allow",
			"Action":  [
				"secretsmanager:GetSecretValue"
      			],
			"Resource": [
				"*"
			]
		},
    	{
            "Action": [
                "kms:ReEncrypt*",
                "kms:GenerateDataKey*",
                "kms:Encrypt",
                "kms:DescribeKey",
                "kms:Decrypt"
            ],
            "Effect": "Allow",
            "Resource": "arn:aws:kms:us-east-1:532931296774:key/ec840a42-08a2-4cc1-af37-a53de9e09027",
            "Sid": ""
        }
	]
}
EOF
}

resource "aws_iam_policy_attachment" "extraction_policy_attach" {
  name       = "${module.workspace.organization}-extraction-lambda-policy-attach-${module.workspace.environment}"
  roles      = [aws_iam_role.iam_role_extraction_lambda.name]
  policy_arn = aws_iam_policy.iam_policy_extraction_lambda.arn
}
