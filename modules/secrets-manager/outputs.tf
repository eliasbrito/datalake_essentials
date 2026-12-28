#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "secret_arn" {
  description = "Endereço único (ARN) do Secret criado no Secrets Manager"
  value       = aws_secretsmanager_secret.default_secrets.arn
}

output "secret_name" {
  description = "Nome oficial do Secret criado no Secrets Manager"
  value       = aws_secretsmanager_secret.default_secrets.name
}