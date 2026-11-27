################################################################################
# OUTPUTS
################################################################################

output "glue_job_name" {
  description = "O nome do AWS Glue Job criado"
  value       = aws_glue_job.glue_job.name
}

output "glue_job_arn" {
  description = "O endereço único (ARN) do AWS Glue Job criado"
  value       = aws_glue_job.glue_job.arn
}