#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "dynamodb_table_name" {
  description = "O nome oficial da tabela do DynamoDB criada"
  value       = aws_dynamodb_table.approvals_table.name
}

output "dynamodb_table_arn" {
  description = "O endereço único (ARN) da tabela do DynamoDB criada"
  value       = aws_dynamodb_table.approvals_table.arn
}