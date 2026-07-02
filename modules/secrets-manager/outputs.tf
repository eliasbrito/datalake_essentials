#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "secret_arn" {
  description = "ARN do Secret criado no Secrets Manager"
  value       = aws_secretsmanager_secret.default_secrets.arn
}