#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "api_glue_job_name" {
  description = "Nome oficial do Glue Job Conector Padrão de API"
  value       = aws_glue_job.generic_api_glue_job.name
}

output "api_glue_job_arn" {
  description = "Endereço único (ARN) do Glue Job Conector Padrão de API"
  value       = aws_glue_job.generic_api_glue_job.arn
}

output "api_glue_role_arn" {
  description = "Endereço único (ARN) do crachá IAM utilizado pelo Conector de API em Glue"
  value       = aws_iam_role.glue_api_role.arn
}