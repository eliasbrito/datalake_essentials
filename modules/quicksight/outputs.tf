#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "athena_workgroup_name" {
  description = "Nome oficial do Workgroup do Amazon Athena criado"
  value       = aws_athena_workgroup.work_group_datalake_template.name
}

output "quicksight_data_source_arn" {
  description = "Endereço único (ARN) da fonte de dados (Data Source) do QuickSight"
  value       = aws_quicksight_data_source.data_source_quicksight.arn
}

output "quicksight_role_arn" {
  description = "Endereço único (ARN) do crachá IAM criado para o QuickSight"
  value       = aws_iam_role.data_source_quicksight_execution_role.arn
}