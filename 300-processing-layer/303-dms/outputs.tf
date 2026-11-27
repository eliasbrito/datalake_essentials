#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "dms_enabled" {
  description = "Indica se a infraestrutura do AWS DMS está ligada (true) ou desligada (false)"
  value       = var.create_dms
}

output "dms_security_group_id" {
  description = "ID do Security Group exclusivo do DMS (usado para liberar acesso no banco de origem)"
  value       = var.create_dms ? aws_security_group.dms_sg[0].id : null
}