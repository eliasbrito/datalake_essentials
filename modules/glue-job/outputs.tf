#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------
output "glue_job_name" {
  description = "O nome do AWS Glue Job criado"
  value       = aws_glue_job.glue_job.name
}