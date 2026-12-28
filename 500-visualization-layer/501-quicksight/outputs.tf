#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "athena_workgroup_name" {
  description = "Nome oficial do Workgroup do Amazon Athena criado"
  value       = module.quicksight.athena_workgroup_name
}

output "quicksight_data_source_arn" {
  description = "Endereço único (ARN) da fonte de dados (Data Source) do QuickSight"
  value       = module.quicksight.quicksight_data_source_arn
}

output "quicksight_role_arn" {
  description = "Endereço único (ARN) do crachá IAM utilizado pelo Amazon QuickSight"
  value       = module.quicksight.quicksight_role_arn
}