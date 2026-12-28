#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "glue_job_raw_to_cleaned_name" {
  description = "Nome oficial do Glue Job de transformação de raw para cleaned"
  value       = module.glue_raw_to_cleaned.glue_job_name
}

output "glue_job_cleaned_to_curated_name" {
  description = "Nome oficial do Glue Job de transformação de cleaned para curated"
  value       = module.glue_cleaned_to_curated.glue_job_name
}

output "role_raw_to_cleaned_arn" {
  description = "Endereço único (ARN) do crachá IAM do Glue Job raw para cleaned"
  value       = aws_iam_role.role_raw_to_cleaned.arn
}

output "role_cleaned_to_curated_arn" {
  description = "Endereço único (ARN) do crachá IAM do Glue Job cleaned para curated"
  value       = aws_iam_role.role_cleaned_to_curated.arn
}