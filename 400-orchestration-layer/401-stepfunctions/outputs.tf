#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "state_machine_name" {
  description = "Nome oficial da máquina de estados do AWS Step Functions"
  value       = module.stepfunction.state_machine_name
}

output "state_machine_arn" {
  description = "Endereço único (ARN) da máquina de estados do AWS Step Functions"
  value       = module.stepfunction.state_machine_arn
}

output "statemachine_role_arn" {
  description = "Endereço único (ARN) do crachá IAM da Step Function"
  value       = module.stepfunction.statemachine_role_arn
}