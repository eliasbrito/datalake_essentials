#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "state_machine_arn" {
  description = "Endereço único (ARN) da Step Function criada"
  value       = aws_sfn_state_machine.data_pipeline_state_machine.arn
}

output "state_machine_name" {
  description = "Nome oficial da Step Function criada"
  value       = aws_sfn_state_machine.data_pipeline_state_machine.name
}

output "statemachine_role_arn" {
  description = "Endereço único (ARN) do crachá IAM da Step Function"
  value       = aws_iam_role.statemachine_role.arn
}