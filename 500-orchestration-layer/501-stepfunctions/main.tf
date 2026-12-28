######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "raw_to_cleaned_job_name" {
  name            = "/${module.workspace.environment}/job-raw-to-cleaned/name"
  with_decryption = true
}

data "aws_ssm_parameter" "raw_to_cleaned_job_arn" {
  name            = "/${module.workspace.environment}/job-raw-to-cleaned/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "cleaned_to_curated_job_name" {
  name            = "/${module.workspace.environment}/job-cleaned-to-curated/name"
  with_decryption = true
}

data "aws_ssm_parameter" "cleaned_to_curated_job_arn" {
  name            = "/${module.workspace.environment}/job-cleaned-to-curated/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "stepfunction_error_catch_topic" {
  name            = "/${module.workspace.environment}/stepfunction-error-catch-topic/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "cleaned_crawler_name" {
  name            = "/${module.workspace.environment}/cleaned-crawler/name"
  with_decryption = true
}

data "aws_ssm_parameter" "cleaned_crawler_arn" {
  name            = "/${module.workspace.environment}/cleaned-crawler/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "curated_crawler_name" {
  name            = "/${module.workspace.environment}/curated-crawler/name"
  with_decryption = true
}

data "aws_ssm_parameter" "curated_crawler_arn" {
  name            = "/${module.workspace.environment}/curated-crawler/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "ssm_param_support_bucket" {
  name = "/${module.workspace.environment}/support-bucket/name"
}

data "aws_ssm_parameter" "ingestion_lambda_function" {
  name            = "/${module.workspace.environment}/ingestion-lambda-function/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "curated_database_name" {
  name            = "/${module.workspace.environment}/curated-database/name"
  with_decryption = true
}

data "aws_ssm_parameter" "ssm_param_ecs_cluster" {
  name            = "/${module.workspace.environment}/ecs-cluster-full-load/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "aws_ecs_task_definition" {
  name            = "/${module.workspace.environment}/ecs-task-definition-full-load/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "task_security_group" {
  name            = "/${module.workspace.environment}/ecs-full-load-sg/id"
  with_decryption = true
}

data "aws_ssm_parameter" "private_subnets" {
  name            = "/${module.workspace.environment}/private-subnet-1/id"
  with_decryption = true
}

data "aws_ssm_parameter" "aws_task_definition_role_name" {
  name            = "/${module.workspace.environment}/ecs-full-load-task-task-definition-role/name"
  with_decryption = true
}

data "aws_ssm_parameter" "aws_ecs_task_definition_execution_role_arn" {
  name            = "/${module.workspace.environment}/ecs-full-load-execution-task-definition-role/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "aws_ecs_task_definition_task_role_arn" {
  name            = "/${module.workspace.environment}/ecs-full-load-task-task-definition-role/arn"
  with_decryption = true
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
resource "aws_sfn_state_machine" "state_machine" {
  name     = "${module.workspace.organization}-workflow-datalake-${module.workspace.environment}"
  role_arn = aws_iam_role.iam_role_for_step_function.arn
  type     = "STANDARD"

  logging_configuration {
    include_execution_data = false
    level                  = "OFF"
  }

  tracing_configuration {
    enabled = false
  }

  definition = jsonencode(
    {
      "Comment" : "State machine for data lake workflow",
      "StartAt" : "Choice",
      "States" : {
        "Choice" : {
          "Type" : "Choice",
          "Choices" : [
            {
              "Variable" : "$.full_load",
              "IsPresent" : true,
              "Next" : "ECS RunTask Full Load"
            }
          ],
          "Default" : "Map Ingestion"
        },
        "ECS RunTask Full Load" : {
          "Type" : "Task",
          "Resource" : "arn:aws:states:::ecs:runTask.sync",
          "Parameters" : {
            "LaunchType" : "FARGATE",
            "Cluster" : "${data.aws_ssm_parameter.ssm_param_ecs_cluster.value}",
            "TaskDefinition" : "${data.aws_ssm_parameter.aws_ecs_task_definition.value}",
            "NetworkConfiguration" : {
              "AwsvpcConfiguration" : {
                "AssignPublicIp" : "ENABLED",
                "SecurityGroups" : [
                  "${data.aws_ssm_parameter.task_security_group.value}"
                ],
                "Subnets" : [
                  "${data.aws_ssm_parameter.private_subnets.value}"
                ]
              }
            },
            "Overrides" : {
              "ContainerOverrides" : [
                {
                  "Environment" : [
                    {
                      "Name" : "INPUT",
                      "Value.$" : "States.JsonToString($.source)"
                    },
                    {
                      "Name" : "TASK_TOKEN_ENV_VARIABLE",
                      "Value.$" : "$$.Task.Token"
                    }
                  ],
                  "Name" : "${module.workspace.organization}-ecs-full-load-${module.workspace.environment}"
                }
              ]
            }
          },
          "Next" : "Glue raw to cleaned",
          "Catch" : [
            {
              "ErrorEquals" : [
                "States.ALL"
              ],
              "Next" : "SNS Data Lake Error"
            }
          ]
        },
        "Choice Crawler Cleaned" : {
          "Choices" : [
            {
              "Next" : "Glue cleaned to curated",
              "StringEquals" : "READY",
              "Variable" : "$.Crawler.State"
            }
          ],
          "Default" : "Wait Crawler Cleaned",
          "Type" : "Choice"
        },
        "Choice Crawler Curated" : {
          "Choices" : [
            {
              "Next" : "Pass",
              "StringEquals" : "READY",
              "Variable" : "$.Crawler.State"
            }
          ],
          "Default" : "Wait Crawler Curated",
          "Type" : "Choice"
        },
        "Fail" : {
          "Type" : "Fail"
        },
        "Glue cleaned to curated" : {
          "Catch" : [
            {
              "ErrorEquals" : [
                "States.ALL"
              ],
              "Next" : "SNS Data Lake Error"
            }
          ],
          "Next" : "Start Crawler Curated",
          "Parameters" : {
            "Arguments" : {
              "--database" : "${data.aws_ssm_parameter.curated_database_name.value}",
              "--region_name" : "${var.aws_region}",
              "--output_path_athena" : "s3://${data.aws_ssm_parameter.ssm_param_support_bucket.value}/athena/"
            },
            "JobName" : "${data.aws_ssm_parameter.cleaned_to_curated_job_name.value}"
          },
          "Resource" : "arn:aws:states:::glue:startJobRun.sync",
          "Type" : "Task"
        },
        "Glue raw to cleaned" : {
          "Catch" : [
            {
              "ErrorEquals" : [
                "States.ALL"
              ],
              "Next" : "SNS Data Lake Error"
            }
          ],
          "Next" : "Start Crawler Cleaned",
          "Parameters" : {
            "Arguments" : {
              "--input.$" : "States.JsonToString($)"
            },
            "JobName" : "${data.aws_ssm_parameter.raw_to_cleaned_job_name.value}"
          },
          "Resource" : "arn:aws:states:::glue:startJobRun.sync",
          "Type" : "Task"
        },
        "Map Ingestion" : {
          "Catch" : [
            {
              "ErrorEquals" : [
                "States.ALL"
              ],
              "Next" : "SNS Data Lake Error"
            }
          ],
          "InputPath" : "$.source",
          "MaxConcurrency" : 2,
          "ItemProcessor" : {
            "ProcessorConfig" : {
              "Mode" : "INLINE"
            },
            "StartAt" : "Lambda Ingestion",
            "States" : {
              "Lambda Ingestion" : {
                "End" : true,
                "OutputPath" : "$.Payload",
                "Parameters" : {
                  "FunctionName" : "${data.aws_ssm_parameter.ingestion_lambda_function.value}:$LATEST",
                  "Payload.$" : "$"
                },
                "Resource" : "arn:aws:states:::lambda:invoke",
                "Retry" : [
                  {
                    "BackoffRate" : 2,
                    "ErrorEquals" : [
                      "Lambda.ServiceException",
                      "Lambda.AWSLambdaException",
                      "Lambda.SdkClientException",
                      "Lambda.TooManyRequestsException"
                    ],
                    "IntervalSeconds" : 1,
                    "MaxAttempts" : 3
                  }
                ],
                "Type" : "Task"
              }
            }
          },
          "Next" : "Glue raw to cleaned",
          "Type" : "Map"
        },
        "Pass" : {
          "End" : true,
          "Type" : "Pass"
        },
        "SNS Data Lake Error" : {
          "Next" : "Fail",
          "Parameters" : {
            "Message.$" : "$",
            "TopicArn" : "${data.aws_ssm_parameter.stepfunction_error_catch_topic.value}"
          },
          "Resource" : "arn:aws:states:::sns:publish",
          "Type" : "Task"
        },
        "Start Crawler Cleaned" : {
          "Catch" : [
            {
              "ErrorEquals" : [
                "States.ALL"
              ],
              "Next" : "SNS Data Lake Error"
            }
          ],
          "Next" : "Status Crawler Cleaned",
          "Parameters" : {
            "Name" : "${data.aws_ssm_parameter.cleaned_crawler_name.value}"
          },
          "Resource" : "arn:aws:states:::aws-sdk:glue:startCrawler",
          "ResultPath" : null,
          "Type" : "Task"
        },
        "Start Crawler Curated" : {
          "Catch" : [
            {
              "ErrorEquals" : [
                "States.ALL"
              ],
              "Next" : "SNS Data Lake Error"
            }
          ],
          "Next" : "Status Crawler Curated",
          "Parameters" : {
            "Name" : "${data.aws_ssm_parameter.curated_crawler_name.value}"
          },
          "Resource" : "arn:aws:states:::aws-sdk:glue:startCrawler",
          "Type" : "Task"
        },
        "Status Crawler Cleaned" : {
          "Next" : "Choice Crawler Cleaned",
          "Parameters" : {
            "Name" : "${data.aws_ssm_parameter.cleaned_crawler_name.value}"
          },
          "Resource" : "arn:aws:states:::aws-sdk:glue:getCrawler",
          "Type" : "Task"
        },
        "Status Crawler Curated" : {
          "Next" : "Choice Crawler Curated",
          "Parameters" : {
            "Name" : "${data.aws_ssm_parameter.curated_crawler_name.value}"
          },
          "Resource" : "arn:aws:states:::aws-sdk:glue:getCrawler",
          "Type" : "Task"
        },
        "Wait Crawler Cleaned" : {
          "Next" : "Status Crawler Cleaned",
          "Seconds" : 30,
          "Type" : "Wait"
        },
        "Wait Crawler Curated" : {
          "Next" : "Status Crawler Curated",
          "Seconds" : 30,
          "Type" : "Wait"
        }
      }
    }
  )
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "state_machine" {
  name  = "/${module.workspace.environment}/step-function/arn"
  value = aws_sfn_state_machine.state_machine.arn
  type  = "String"
}




