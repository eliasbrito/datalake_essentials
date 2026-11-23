#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------
output "dynamodb_table_name" {
  description = "O nome da tabela do DynamoDB criada"
  value       = aws_dynamodb_table.approvals_table.name
}