######################################################################################################################
# CLEAN LAMBDDA
######################################################################################################################
resource "aws_iam_role" "iam_role_ingestion_lambda" {
  name = "${module.workspace.organization}-ingestion-${module.workspace.environment}"
  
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

resource "aws_iam_policy" "iam_policy_ingestion_lambda" {
  	name = "${module.workspace.organization}-ingestion-${module.workspace.environment}"
  	policy = <<EOT
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "*",
      "Effect": "Allow"
    },
    {      
      "Effect": "Allow",
      "Action": [
          "s3:DeleteObject",
          "s3:GetObject",
          "s3:PutObject",
		  "s3:ListBucket"
      ],
      "Resource": ["${data.aws_ssm_parameter.ssm_param_raw_bucket_arn.value}/*",
                   "${data.aws_ssm_parameter.ssm_param_raw_bucket_arn.value}"]
    },
    {
      "Effect": "Allow",
      "Action": "secretsmanager:GetSecretValue",
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": [
        "ec2:CreateNetworkInterface",
        "ec2:DescribeNetworkInterfaces",
        "ec2:DeleteNetworkInterface"
      ],
        "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action":  [
        "ssm:GetParameter",
        "ssm:PutParameter"
        ],
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": "glue:GetConnection",
      "Resource": "*"
    }	
  ]
}
EOT
}

resource "aws_iam_policy_attachment" "ingestion-policy-attach" {
  name       = "${module.workspace.organization}-ingestion-lambda-policy-attach-${module.workspace.environment}"
  roles 	 = [aws_iam_role.iam_role_ingestion_lambda.name]
  policy_arn = aws_iam_policy.iam_policy_ingestion_lambda.arn
}