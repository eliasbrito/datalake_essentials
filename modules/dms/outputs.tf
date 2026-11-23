#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "replication_instance_arn" {
  description = "ARN da Instância de Replicação do DMS"
  value       = aws_dms_replication_instance.dms_replication_instance.replication_instance_arn
}

output "replication_instance_private_ips" {
  description = "Lista de IPs privados atribuídos à Instância de Replicação (Útil para regras de firewall/Security Groups)"
  value       = aws_dms_replication_instance.dms_replication_instance.replication_instance_private_ips
}

output "replication_task_arn" {
  description = "ARN da Tarefa de Replicação do DMS"
  value       = aws_dms_replication_task.dms_replication_task.replication_task_arn
}

output "source_endpoint_arn" {
  description = "ARN do Endpoint de Origem (Source)"
  value       = aws_dms_endpoint.source_dms_endpoint.endpoint_arn
}

output "target_endpoint_arn" {
  description = "ARN do Endpoint de Destino (Target)"
  value       = aws_dms_endpoint.target_dms_endpoint.endpoint_arn
}