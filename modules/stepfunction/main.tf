################################################################################
# RASCUNHOS INTERNOS (Montagem Dinâmica das Permissões)
################################################################################

locals {
  policy_statements = concat(
    length(var.glue_job_arns_to_allow) > 0 ? [
      {
        Sid    = "GlueJobsAccess"
        Effect = "Allow"
        Action = [
          "glue:StartJobRun",
          "glue:GetJobRun",
          "glue:GetJobRuns",
          "glue:BatchStopJobRun"
        ]
        Resource = var.glue_job_arns_to_allow
      }
    ] : [],
    length(var.glue_crawler_arns_to_allow) > 0 ? [
      {
        Sid    = "GlueCrawlersAccess"
        Effect = "Allow"
        Action = [
          "glue:StartCrawler",
          "glue:GetCrawler"
        ]
        Resource = var.glue_crawler_arns_to_allow
      }
    ] : [],
    length(var.lambda_arns_to_allow) > 0 ? [
      {
        Sid    = "LambdaAccess"
        Effect = "Allow"
        Action = [
          "lambda:InvokeFunction"
        ]
        Resource = var.lambda_arns_to_allow
      }
    ] : []
  )
}

################################################################################
# IAM ROLE & POLICIES 
################################################################################

resource "aws_iam_role" "statemachine_role" {
  name = "${var.project_name}-${var.name}-role-${terraform.workspace}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "states.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "statemachine_policy" {
  count       = length(local.policy_statements) > 0 ? 1 : 0
  name        = "${var.project_name}-${var.name}-policy-${terraform.workspace}"
  path        = "/"
  description = "Política de execução para a Step Function ${var.name} do projeto ${var.project_name}"

  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = local.policy_statements
  })
}

resource "aws_iam_role_policy_attachment" "statemachine_attachment" {
  count      = length(local.policy_statements) > 0 ? 1 : 0
  role       = aws_iam_role.statemachine_role.name
  policy_arn = aws_iam_policy.statemachine_policy[0].arn
}

################################################################################
# STEP FUNCTION (STATE MACHINE)
################################################################################

resource "aws_sfn_state_machine" "data_pipeline_state_machine" {
  name       = "${var.project_name}-${var.name}-${terraform.workspace}"
  role_arn   = aws_iam_role.statemachine_role.arn
  type       = var.type
  definition = var.state_machine_definition

  depends_on = [
    aws_iam_role_policy_attachment.statemachine_attachment
  ]
}