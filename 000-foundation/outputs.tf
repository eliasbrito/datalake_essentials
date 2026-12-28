#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "kms_key_arn" {
  description = "Endereço único (ARN) da chave mestra KMS global do Data Lake"
  value       = aws_kms_key.datalake_key.arn
}

output "ecr_repository_url" {
  description = "Endereço (URL) do repositório de contêineres ECR para cargas históricas"
  value       = aws_ecr_repository.historical_processing.repository_url
}

output "infra_logs_bucket_name" {
  description = "Nome oficial do bucket S3 dedicado à auditoria e logs de acesso"
  value       = aws_s3_bucket.infra_logs.id
}