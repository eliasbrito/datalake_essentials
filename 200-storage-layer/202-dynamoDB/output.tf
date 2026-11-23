#------------------------------------------------------------------------------
# Output
#------------------------------------------------------------------------------

output "dynamodb_table_name" {
  description = "Nome da tabela de aprovação do DynamoDB"
  value       = module.dynamodb_approvals_table.dynamodb_table_name
}