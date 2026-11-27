#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "lakeformation_role_arn" {
  description = "Endereço único (ARN) do crachá IAM criado para o AWS Lake Formation"
  value       = module.lakeformation.lakeformation_role_arn
}

output "registered_s3_locations" {
  description = "Mapa com os baldes S3 registrados sob governança do AWS Lake Formation"
  value       = { for zone, resource in aws_lakeformation_resource.s3_buckets : zone => resource.arn }
}