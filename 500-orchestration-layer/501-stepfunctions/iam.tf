######################################################################################################################
# ROLE AND POLICY STATE MACHINE
######################################################################################################################
resource "aws_iam_role" "iam_role_for_step_function" {
  name = "${module.workspace.organization}-datalake-step-function-role-${module.workspace.environment}"
  assume_role_policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Effect" : "Allow",
        "Principal" : {
          "Service" : "states.amazonaws.com"
        },
        "Action" : "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_policy" "iam_policy_for_step_function" {
  name        = "${module.workspace.organization}-datalake-step-function-policy-${module.workspace.environment}"
  description = "Policy for step function workflow"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        "Effect" : "Allow",
        "Action" : [
          "sns:Publish"
        ],
        "Resource" : [
          "${data.aws_ssm_parameter.stepfunction_error_catch_topic.value}"
        ]
      },
      {
        "Effect" : "Allow",
        "Action" : [          
          "glue:StartJobRun",
          "glue:GetJobRun",
          "glue:GetJobRuns",
          "glue:BatchStopJobRun"
        ],
        "Resource" : [
          "${data.aws_ssm_parameter.raw_to_cleaned_job_arn.value}",
          "${data.aws_ssm_parameter.cleaned_to_curated_job_arn.value}"    
        ]
      },
      {
        "Effect" : "Allow",
        "Action" : [          
          "glue:StartCrawler",
          "glue:GetCrawler"
        ],
        "Resource" : [
          "${data.aws_ssm_parameter.cleaned_crawler_arn.value}",
          "${data.aws_ssm_parameter.curated_crawler_arn.value}"
        ]
      },
      {
        "Effect" : "Allow",
        "Action" : [
          "lambda:InvokeFunction"
        ],
        "Resource" : [
          "${data.aws_ssm_parameter.ingestion_lambda_function.value}:$LATEST"
        ]
      },
      {
        "Effect": "Allow",
        "Action": [
            "ecs:RunTask"
        ],
        "Resource": [
            "${data.aws_ssm_parameter.aws_ecs_task_definition.value}"
        ]
      },
      {
        "Effect": "Allow",
        "Action": [
          "events:PutTargets",
          "events:PutRule",
          "events:DescribeRule"
        ],
        "Resource": [
          "arn:aws:events:${var.aws_region}:${data.aws_caller_identity.current.account_id}:rule/StepFunctionsGetEventsForECSTaskRule"
        ]
      },
      {
        "Action": "iam:PassRole",
        "Effect": "Allow",
        "Resource": [
          "${data.aws_ssm_parameter.aws_ecs_task_definition_execution_role_arn.value}",
          "${data.aws_ssm_parameter.aws_ecs_task_definition_task_role_arn.value}"
        ],
        "Condition": {
          "StringLike": {
            "iam:PassedToService": "ecs-tasks.amazonaws.com"
          }
        }
      }
    ]
  })
}


resource "aws_iam_policy_attachment" "iam_attach_policy_for_step_function" {
  name = "${module.workspace.organization}-datalake-step-function-policy-attachment-${module.workspace.environment}"
  roles = [
    aws_iam_role.iam_role_for_step_function.name
  ]
  policy_arn = aws_iam_policy.iam_policy_for_step_function.arn
}


# ATTACHMENT NEW POLICY TASKS
resource "aws_iam_policy" "iam_policy_for_task_to_step" {
  name = "${module.workspace.organization}-ecs-full-load-step-function-policy-${module.workspace.environment}"
  
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "states:SendTaskFailure",
          "states:SendTaskSuccess"
        ],
        Resource = "${aws_sfn_state_machine.state_machine.arn}"
      }
    ]
  })
}

resource "aws_iam_policy_attachment" "iam_attach_policy_for_task" {
  name = "${module.workspace.organization}-task-full-load-policy-attachment-${module.workspace.environment}"
  roles = [
    data.aws_ssm_parameter.aws_task_definition_role_name.value,
  ]
  policy_arn = aws_iam_policy.iam_policy_for_task_to_step.arn
}