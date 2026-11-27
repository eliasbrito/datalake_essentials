#------------------------------------------------------------------------------
# Output
#------------------------------------------------------------------------------

output "dynamodb_table_name" {
  description = "Nome oficial da tabela de aprovações no DynamoDB"
  value       = module.dynamodb_approvals_table.dynamodb_table_name
}

output "dynamodb_table_arn" {
  description = "Endereço único (ARN) da tabela de aprovações no DynamoDB"
  value       = module.dynamodb_approvals_table.dynamodb_table_arn
}