#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "lakeformation_role_arn" {
  description = "Endereço único (ARN) do crachá IAM criado para o AWS Lake Formation"
  value       = aws_iam_role.lakeformation_role.arn
}

output "registered_s3_buckets" {
  description = "Mapa com os apelidos e ARNs dos buckets S3 registrados no Lake Formation"
  value       = { for key, res in aws_lakeformation_resource.buckets : key => res.arn }
}