module "workspace" {
  source         = "../workspace"
  workspace_name = terraform.workspace
}

resource "aws_sfn_state_machine" "data_pipeline_state_machine" {
    definition    = jsonencode(
{
  "Comment": "Stepfunction criado pelo modulo datalake",
  "StartAt": "raw_to_cleaned",
  "States": {
    "cleaned_crawler": {
      "Next": "GetCleanedCrawler",
      "Parameters": {
        "Name": "${data.aws_ssm_parameter.ssm_param_cleaned_crawler_name.value}"
      },
      "Resource": "arn:aws:states:::aws-sdk:glue:startCrawler",
      "Type": "Task"
    },
    "GetCleanedCrawler": {
      "Type": "Task",
      "Next": "ChoiceCleaned",
      "Parameters": {
        "Name": "${data.aws_ssm_parameter.ssm_param_cleaned_crawler_name.value}"
      },
      "Resource": "arn:aws:states:::aws-sdk:glue:getCrawler",
      "ResultPath": "$.CrawlerResult"
    },
    "ChoiceCleaned": {
      "Type": "Choice",
      "Choices": [
        {
          "Not": {
            "Variable": "$.CrawlerResult.Crawler.State",
            "StringEquals": "READY"
          },
          "Next": "WaitCleaned"
        }
      ],
      "Default": "cleaned_to_curated"
    },
    "WaitCleaned": {
      "Type": "Wait",
      "Seconds": 30,
      "Next": "GetCleanedCrawler"
    },
    "cleaned_to_curated": {
      "Next": "curated_crawler",
      "Parameters": {
        "JobName": "${data.aws_ssm_parameter.ssm_param_job_cleaned_to_curated_name.value}"
      },
      "Resource": "arn:aws:states:::glue:startJobRun.sync",
      "Type": "Task"
    },
    "curated_crawler": {
      "Parameters": {
        "Name": "${data.aws_ssm_parameter.ssm_param_curated_crawler_name.value}"
      },
      "Resource": "arn:aws:states:::aws-sdk:glue:startCrawler",
      "Type": "Task",
      "Next": "GetCuratedCrawler"
    },
    "GetCuratedCrawler": {
      "Type": "Task",
      "Parameters": {
        "Name": "${data.aws_ssm_parameter.ssm_param_curated_crawler_name.value}"
      },
      "Resource": "arn:aws:states:::aws-sdk:glue:getCrawler",
      "ResultPath": "$.CrawlerResult",
      "Next": "Choice"
    },
    "Choice": {
      "Type": "Choice",
      "Choices": [
        {
          "Not": {
            "Variable": "$.CrawlerResult.Crawler.State",
            "StringEquals": "READY"
          },
          "Next": "WaitCurated"
        }
      ],
      "Default": "Success"
    },
    "Success": {
      "Type": "Succeed"
    },
    "WaitCurated": {
      "Type": "Wait",
      "Seconds": 30,
      "Next": "GetCuratedCrawler"
    },
    "raw_to_cleaned": {
      "Next": "cleaned_crawler",
      "Parameters": {
        "JobName": "${data.aws_ssm_parameter.ssm_param_job_raw_to_cleaned_name.value}"
      },
      "Resource": "arn:aws:states:::glue:startJobRun.sync",
      "Type": "Task"
    }
  }
}
    )
    name          = "${var.name}-${module.workspace.environment}"
    role_arn      = aws_iam_role.statemachine_role.arn
    type          = "${var.type}"
}


resource "aws_iam_role" "statemachine_role" {
  name = "${module.workspace.organization}-statemachine-role-${module.workspace.environment}"
  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "states.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy" "statemachine_policy" {
  name        = "${module.workspace.organization}-statemachine-policy-${module.workspace.environment}"
  path        = "/"
  description = "The ${module.workspace.organization} Datalake stepfunctions policy"
  policy      = <<EOT
{
  "Version": "2012-10-17",
  "Statement": [
      {
          "Sid": "VisualEditor0",
          "Effect": "Allow",
          "Action": [
              "glue:StartJobRun",
              "glue:GetJobRun",
              "glue:GetJobRuns",
              "glue:BatchStopJobRun"
          ],
          "Resource": [
              "arn:aws:glue:us-east-1:${data.aws_caller_identity.current.account_id}:job/${data.aws_ssm_parameter.ssm_param_job_raw_to_cleaned_name.value}",
              "arn:aws:glue:us-east-1:${data.aws_caller_identity.current.account_id}:job/${data.aws_ssm_parameter.ssm_param_job_cleaned_to_curated_name.value}"
          ]
      },
      {
          "Sid": "VisualEditor1",
          "Effect": "Allow",
          "Action": [
            "glue:StartCrawler",
            "glue:GetCrawler"
          ],
          "Resource": [
              "${data.aws_ssm_parameter.ssm_param_cleaned_crawler_arn.value}",
              "${data.aws_ssm_parameter.ssm_param_curated_crawler_arn.value}"
          ]
      }
  ]
}
EOT
}

resource "aws_iam_role_policy_attachment" "statemachine_attachment" {
  role       = aws_iam_role.statemachine_role.name
  policy_arn = aws_iam_policy.statemachine_policy.arn
}






