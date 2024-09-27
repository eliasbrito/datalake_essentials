# ######################################################################################################################
# # ECS - TASK ROLE/POLICY
# ######################################################################################################################
# POLICY
resource "aws_iam_policy" "ecs_task_policy" {
  	name = "${module.workspace.organization}-ecs-full-load-task-policy-${module.workspace.environment}"
  	policy = <<EOF
{
	"Version": "2012-10-17",
	"Statement": [
		{
			"Effect": "Allow",
			"Action": [						
				"s3:ListBucket",
				"s3:PutObject",
				"s3:DeleteObject"
			],
			"Resource": [
				"${data.aws_ssm_parameter.ssm_param_raw_bucket_arn.value}",
				"${data.aws_ssm_parameter.ssm_param_raw_bucket_arn.value}/*"
			]
		},
		{
			"Effect": "Allow",
			"Action":  [
				"secretsmanager:GetSecretValue"
      		],
			"Resource": [
				"arn:aws:secretsmanager:${var.aws_region}:${data.aws_caller_identity.current.account_id}:secret:prod/CLIENTE/Bitrix-*",
				"arn:aws:secretsmanager:${var.aws_region}:${data.aws_caller_identity.current.account_id}:secret:prod/CLIENTE/DataLake/MySQL-*"
			]
		},
		{
			"Effect": "Allow",
			"Action": "glue:GetConnection",
			"Resource": [
				"arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:connection/${data.aws_ssm_parameter.glue_connection_mysql_name.value}",
				"arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:catalog"
			]
		},
		{
			"Effect": "Allow",
			"Action":  [
				"ssm:GetParameter"
				],
			"Resource": [
				"${data.aws_ssm_parameter.list_groups_id_bitrix.arn}"
			]
		}
	]
}
EOF
}

# ROLE
resource "aws_iam_role" "ecs_task_role" {
  name = "${module.workspace.organization}-ecs-full-load-task-role-${module.workspace.environment}"
  path = "/"
  assume_role_policy = "${data.aws_iam_policy_document.ecs_task_iam_policy.json}"
}

# ASSUME ROLE
data "aws_iam_policy_document" "ecs_task_iam_policy" {
    statement {
        actions = ["sts:AssumeRole"]
        principals {
            type = "Service"
            identifiers = ["ecs-tasks.amazonaws.com"]
        }
    }
}

# ATTACHMENT
resource "aws_iam_role_policy_attachment" "ecs_task_role_attachment" {
  role = "${aws_iam_role.ecs_task_role.name}"
  policy_arn = "${aws_iam_policy.ecs_task_policy.arn}"
}

# ######################################################################################################################
# # ECS - EXECUTION ROLE/POLICY
# ######################################################################################################################
# POLICY
resource "aws_iam_policy" "ecs_execution_policy" {
  	name = "${module.workspace.organization}-ecs-full-load-execution-policy-${module.workspace.environment}"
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
            "Action": [
                "ecr:GetAuthorizationToken",
                "ecr:BatchCheckLayerAvailability",
                "ecr:GetDownloadUrlForLayer",
                "ecr:BatchGetImage"
            ],
            "Effect": "Allow",
            "Resource": "*"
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
		}
	]
}
EOF
}

# ROLE
resource "aws_iam_role" "ecs_execution_role" {
  name = "${module.workspace.organization}-ecs-full-load-execution-role-${module.workspace.environment}"
  path = "/"
  assume_role_policy = "${data.aws_iam_policy_document.ecs_execution_iam_policy.json}"
}

# ASSUME ROLE
data "aws_iam_policy_document" "ecs_execution_iam_policy" {
    statement {
        actions = ["sts:AssumeRole"]
        principals {
            type = "Service"
            identifiers = ["ecs-tasks.amazonaws.com"]
        }
    }
}

# ATTACHMENT
resource "aws_iam_role_policy_attachment" "ecs_execution_role_attachment" {
  role = "${aws_iam_role.ecs_execution_role.name}"
  policy_arn = "${aws_iam_policy.ecs_execution_policy.arn}"
}
