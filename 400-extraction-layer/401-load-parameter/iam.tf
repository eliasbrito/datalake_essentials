######################################################################################################################
# ROLE AND POLICY LAMBDDA load EVENT
######################################################################################################################
resource "aws_iam_role" "iam_role_load_event_lambda" {
  name = "${module.workspace.organization}-load-event-${module.workspace.environment}"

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

resource "aws_iam_policy" "iam_policy_load_event_lambda" {
  name   = "${module.workspace.organization}-load-event-${module.workspace.environment}"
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
				"dynamodb:GetItem",
        "dynamodb:Scan",
        "dynamodb:Query"
				
			],
			"Resource": [
				"${data.aws_ssm_parameter.dynamodb_config_ingestion_tables_arn.value}"
			]
		}
  ]
}
EOT
}

resource "aws_iam_policy_attachment" "load_event_policy_attach" {
  name       = "${module.workspace.organization}-load-event-lambda-policy-attach-${module.workspace.environment}"
  roles      = [aws_iam_role.iam_role_load_event_lambda.name]
  policy_arn = aws_iam_policy.iam_policy_load_event_lambda.arn
}