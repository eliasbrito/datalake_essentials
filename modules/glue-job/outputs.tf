#######################################################################################################################
# OUTPUTS
#######################################################################################################################
output "glue_job_name" {
<<<<<<< HEAD
  description = "O nome do AWS Glue Job criado"
  value       = aws_glue_job.glue_job.name
=======
  value = aws_glue_job.glue_job.name
}

output "glue_job_arn" {
  value = aws_glue_job.glue_job.arn
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
}