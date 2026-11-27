#------------------------------------------------------------------------------
# Output
#------------------------------------------------------------------------------

output "raw_bucket_name" {
  description = "Nome do bucket Raw (Bronze)"
  value       = module.raw_s3_bucket.bucket_id
}

output "cleaned_bucket_name" {
  description = "Nome do bucket Cleaned (Silver)"
  value       = module.cleaned_s3_bucket.bucket_id
}

output "curated_bucket_name" {
  description = "Nome do bucket Curated (Gold)"
  value       = module.curated_s3_bucket.bucket_id
}

output "support_bucket_name" {
  description = "Nome do bucket de Suporte"
  value       = module.support_s3_bucket.bucket_id
}