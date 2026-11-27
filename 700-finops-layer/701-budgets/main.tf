################################################################################
# CATÁLOGO DE ORÇAMENTOS DO DATA LAKE 
################################################################################

locals {
  budgets = {
    global-cost = {
      limit_amount      = var.global_limit
      threshold         = 90
      notification_type = "ACTUAL"
      cost_filters      = []
    }
    layer200-cost = {
      limit_amount      = var.layer_200_limit
      threshold         = 85
      notification_type = "FORECASTED"
      cost_filters = [
        {
          name   = "TagKeyValue"
          values = ["user:Layer$200-storage-layer"]
        }
      ]
    }
    layer300-cost = {
      limit_amount      = var.layer_300_limit
      threshold         = 85
      notification_type = "FORECASTED"
      cost_filters = [
        {
          name   = "TagKeyValue"
          values = ["user:Layer$300-processing-layer"]
        }
      ]
    }
    layer400-cost = {
      limit_amount      = var.layer_400_limit
      threshold         = 85
      notification_type = "FORECASTED"
      cost_filters = [
        {
          name   = "TagKeyValue"
          values = ["user:Layer$400-orchestration-layer"]
        }
      ]
    }
    layer500-cost = {
      limit_amount      = var.layer_500_limit
      threshold         = 85
      notification_type = "FORECASTED"
      cost_filters = [
        {
          name   = "TagKeyValue"
          values = ["user:Layer$500-visualization-layer"]
        }
      ]
    }
    layer600-cost = {
      limit_amount      = var.layer_600_limit
      threshold         = 85
      notification_type = "FORECASTED"
      cost_filters = [
        {
          name   = "TagKeyValue"
          values = ["user:Layer$600-security-layer"]
        }
      ]
    }
    cloudwatch-cost = {
      limit_amount      = var.cloudwatch_limit
      threshold         = 80
      notification_type = "ACTUAL"
      cost_filters = [
        {
          name   = "Service"
          values = ["Amazon CloudWatch"]
        }
      ]
    }
  }
}

################################################################################
# CHAMADA DO MÓDULO GENÉRICO (Fabrica os 7 Orçamentos Automaticamente)
################################################################################

module "budgets" {
  source   = "../../modules/budgets"
  for_each = local.budgets

  project_name               = var.project_name
  budget_name                = each.key
  limit_amount               = each.value.limit_amount
  threshold                  = each.value.threshold
  notification_type          = each.value.notification_type
  cost_filters               = each.value.cost_filters
  subscriber_email_addresses = [var.alert_email]
}