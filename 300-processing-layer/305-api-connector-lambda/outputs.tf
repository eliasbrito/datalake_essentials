#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "api_lambda_name" {
  description = "Nome oficial da função AWS Lambda Conector Padrão de API"
  value       = aws_lambda_function.generic_api_lambda.function_name
}

output "api_lambda_arn" {
  description = "Endereço único (ARN) da função AWS Lambda Conector Padrão de API"
  value       = aws_lambda_function.generic_api_lambda.arn
}

output "api_lambda_role_arn" {
  description = "Endereço único (ARN) do crachá IAM utilizado pelo Conector de API em Lambda"
  value       = aws_iam_role.lambda_role.arn
}