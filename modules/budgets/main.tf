################################################################################
# AWS BUDGETS (Alarme de Custos)
################################################################################

resource "aws_budgets_budget" "this" {
  name         = "${var.project_name}-${var.budget_name}-${terraform.workspace}"
  budget_type  = var.budget_type
  limit_amount = var.limit_amount
  limit_unit   = var.limit_unit
  time_unit    = var.time_unit

  dynamic "cost_filter" {
    for_each = var.cost_filters

    content {
      name   = cost_filter.value.name
      values = cost_filter.value.values
    }
  }

  notification {
    comparison_operator        = var.comparison_operator
    threshold                  = var.threshold
    threshold_type             = var.threshold_type
    notification_type          = var.notification_type
    subscriber_email_addresses = var.subscriber_email_addresses
  }
}