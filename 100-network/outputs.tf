#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "vpc_id" {
  description = "Identificador (ID) da VPC ativa utilizada pelo Data Lake"
  value       = var.create_vpc ? aws_vpc.this[0].id : var.existing_vpc_id
}

output "private_subnet_ids" {
  description = "Lista com os IDs das subnets privadas (onde rodam os robôs e bancos)"
  value       = var.create_vpc ? aws_subnet.private[*].id : var.existing_private_subnet_ids
}

output "public_subnet_ids" {
  description = "Lista com os IDs das subnets públicas (onde fica o NAT Gateway)"
  value       = var.create_vpc ? aws_subnet.public[*].id : []
}

output "nat_gateway_public_ip" {
  description = "Endereço IP público fixo do NAT Gateway (útil para liberar acesso em APIs externas)"
  value       = var.create_vpc ? aws_eip.nat[0].public_ip : null
}