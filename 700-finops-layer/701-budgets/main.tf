################################################################################
# 1. GLOBAL BUDGET (Maximum Protection Fence)
################################################################################
resource "aws_budgets_budget" "datalake_global" {
  name         = "datalake-global-cost-${terraform.workspace}"
  budget_type  = "COST"
  limit_amount = var.global_limit
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 90
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]
  }
}

################################################################################
# 2. LAYER 200 BUDGET (STORAGE)
################################################################################
resource "aws_budgets_budget" "layer_200" {
  name         = "datalake-layer200-cost-${terraform.workspace}"
  budget_type  = "COST"
  limit_amount = var.layer_200_limit
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  cost_filter {
    name   = "TagKeyValue"
    # O prefixo "user:" indica à AWS que esta é uma tag criada por um usuário
    values = ["Layer$200-storage-layer"]
  }

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 85
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]
  }
}

################################################################################
# 3. LAYER 300 BUDGET (PROCESSING)
################################################################################
resource "aws_budgets_budget" "layer_300" {
  name         = "datalake-layer300-cost-${terraform.workspace}"
  budget_type  = "COST"
  limit_amount = var.layer_300_limit
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  cost_filter {
    name   = "TagKeyValue"
    values = ["Layer$300-processing-layer"]
  }

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 85
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]
  }
}

################################################################################
# 4. LAYER 400 BUDGET (ORCHESTRATION)
################################################################################
resource "aws_budgets_budget" "layer_400" {
  name         = "datalake-layer400-cost-${terraform.workspace}"
  budget_type  = "COST"
  limit_amount = var.layer_400_limit
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  cost_filter {
    name   = "TagKeyValue"
    values = ["Layer$400-stepfunctions"]
  }

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 85
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]
  }
}

################################################################################
# 5. LAYER 500 BUDGET (VISUALIZATION)
################################################################################
resource "aws_budgets_budget" "layer_500" {
  name         = "datalake-layer500-cost-${terraform.workspace}"
  budget_type  = "COST"
  limit_amount = var.layer_500_limit
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  cost_filter {
    name   = "TagKeyValue"
    values = ["Layer$500-visualization-layer"]
  }

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 85
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]
  }
}

################################################################################
# 6. SPECIFIC SERVICE BUDGET (CloudWatch Logs)
################################################################################
resource "aws_budgets_budget" "service_cloudwatch" {
  name         = "datalake-cloudwatch-cost-${terraform.workspace}"
  budget_type  = "COST"
  limit_amount = var.cloudwatch_limit
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  cost_filter {
    name   = "Service"
    values = ["Amazon CloudWatch"] 
  }

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 80
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]
  }
}