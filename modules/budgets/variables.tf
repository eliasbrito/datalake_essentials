#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

variable "budget_name" {
  description = "Nome base do orçamento (ex: global-cost, layer200-cost, cloudwatch-cost)"
  type        = string
}

variable "budget_type" {
  description = "Tipo de orçamento na AWS (COST para gastos em dinheiro, USAGE para uso)"
  type        = string
  default     = "COST"
}

variable "limit_amount" {
  description = "Valor máximo permitido no período, informado como texto (ex: '50')"
  type        = string
}

variable "limit_unit" {
  description = "Moeda do limite (padrão AWS: USD)"
  type        = string
  default     = "USD"
}

variable "time_unit" {
  description = "Periodicidade do orçamento (MONTHLY, QUARTERLY ou ANNUALLY)"
  type        = string
  default     = "MONTHLY"
}

variable "cost_filters" {
  description = "Lista opcional de filtros de custo (ex: TagKeyValue ou Service). Vazio vigia a conta inteira"
  type = list(object({
    name   = string
    values = list(string)
  }))
  default = []
}

variable "comparison_operator" {
  description = "Operador de comparação do gatilho (GREATER_THAN, LESS_THAN ou EQUAL_TO)"
  type        = string
  default     = "GREATER_THAN"
}

variable "threshold" {
  description = "Porcentagem ou valor que dispara o alerta (ex: 85 para 85%)"
  type        = number
  default     = 85
}

variable "threshold_type" {
  description = "Tipo do gatilho: PERCENTAGE (porcentagem) ou ABSOLUTE_VALUE (valor fixo)"
  type        = string
  default     = "PERCENTAGE"
}

variable "notification_type" {
  description = "Tipo do alerta: ACTUAL (gasto já ocorrido) ou FORECASTED (previsão de gasto)"
  type        = string
  default     = "FORECASTED"
}

variable "subscriber_email_addresses" {
  description = "Lista de e-mails que receberão os alertas do AWS Budgets"
  type        = list(string)
}