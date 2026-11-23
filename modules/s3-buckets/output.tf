######################################################################################################################
# OUTPUTS
######################################################################################################################
output "bucket_arn" {
  description = "ARN oficial do bucket S3 criado"
  value       = aws_s3_bucket.s3_bucket.arn
}

output "bucket_id" {
  description = "ID (nome literal) do bucket S3 criado"
  value       = aws_s3_bucket.s3_bucket.id
}