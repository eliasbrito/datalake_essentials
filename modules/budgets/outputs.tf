#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "budget_id" {
  description = "ID interno do orçamento criado no AWS Budgets"
  value       = aws_budgets_budget.this.id
}

output "budget_name" {
  description = "Nome oficial do orçamento criado no AWS Budgets"
  value       = aws_budgets_budget.this.name
}

output "budget_arn" {
  description = "Endereço único (ARN) do orçamento criado no AWS Budgets"
  value       = aws_budgets_budget.this.arn
}