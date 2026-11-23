################################################################################
# STEP FUNCTION (STATE MACHINE)
################################################################################

resource "aws_sfn_state_machine" "data_pipeline_state_machine" {
  name       = "${var.name}-${terraform.workspace}"
  role_arn   = aws_iam_role.statemachine_role.arn
  type       = var.type
  
  # A máquina de estados agora é injetada de fora, tornando o módulo 100% dinâmico!
  definition = var.state_machine_definition 
}

################################################################################
# IAM ROLE & POLICIES (Least Privilege)
################################################################################

resource "aws_iam_role" "statemachine_role" {
  name = "${var.project_name}-statemachine-role-${terraform.workspace}"
  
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
  name        = "${var.project_name}-statemachine-policy-${terraform.workspace}"
  path        = "/"
  description = "Politica de execucao para a Step Function do projeto ${var.project_name}"
  
  # A política também passa a ser construída dinamicamente com base nas variáveis recebidas
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "glue:StartJobRun",
          "glue:GetJobRun",
          "glue:GetJobRuns",
          "glue:BatchStopJobRun"
        ]
        Resource = var.glue_job_arns_to_allow
      },
      {
        Effect = "Allow"
        Action = [
          "glue:StartCrawler",
          "glue:GetCrawler"
        ]
        Resource = var.glue_crawler_arns_to_allow
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "statemachine_attachment" {
  role       = aws_iam_role.statemachine_role.name
  policy_arn = aws_iam_policy.statemachine_policy.arn
}