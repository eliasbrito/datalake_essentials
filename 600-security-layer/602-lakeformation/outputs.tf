#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "lakeformation_role_arn" {
  description = "Endereço único (ARN) do crachá IAM criado para o AWS Lake Formation"
  value       = module.lakeformation.lakeformation_role_arn
}

output "registered_s3_buckets" {
  description = "Mapa com os buckets S3 registrados sob governança do AWS Lake Formation"
  value       = module.lakeformation.registered_s3_buckets
}