output "azs" {
  description = "Uma lista de zonas de disponibilidade especificadas como argumento para este módulo"
  value       = try(module.vpc[0].azs, "")
}

output "data_route_table_association_ids" {
  description = "Lista de IDs da associação da tabela de rotas de dados"
  value       = try(module.vpc[0].database_route_table_association_ids, [])
}

output "data_route_table_ids" {
  description = "Lista de IDs das tabelas de rotas de dados"
  value       = try(module.vpc[0].database_route_table_ids, [])
}

output "data_subnet_arns" {
  description = "Lista de ARNs das sub-redes de dados"
  value       = try(module.vpc[0].database_subnet_arns, [])
}

output "data_subnet_group" {
  description = "ID do grupo de sub-redes de dados"
  value       = try(module.vpc[0].database_subnet_group, [])
}

output "data_subnet_group_name" {
  description = "Nome do grupo de sub-redes de dados. Este nome de grupo de sub-redes é o mesmo nome desta VPC."
  value       = try(module.vpc[0].name, "")
}

output "data_subnets" {
  description = "Lista de IDs das sub-redes de dados"
  value       = try(module.vpc[0].database_subnets, [])
}

output "data_subnets_cidr_blocks" {
  description = "Lista de blocos CIDR das sub-redes de dados"
  value       = try(module.vpc[0].database_subnets_cidr_blocks, [])
}

output "default_vpc_default_network_acl_id" {
  description = "O ID da ACL de rede padrão da VPC Padrão"
  value       = try(module.vpc[0].default_vpc_default_network_acl_id, "")
}

output "default_vpc_default_route_table_id" {
  description = "O ID da tabela de rotas padrão da VPC Padrão"
  value       = try(module.vpc[0].default_vpc_default_route_table_id, "")
}

output "default_vpc_default_security_group_id" {
  description = "O ID do grupo de segurança criado por padrão na criação da VPC Padrão"
  value       = try(module.vpc[0].default_vpc_default_security_group_id, "")
}

output "default_security_group_id" {
  description = "O ID do grupo de segurança criado por padrão na criação da VPC"
  value       = try(module.vpc[0].default_security_group_id, "")
}

output "intra_route_table_association_ids" {
  description = "Lista de IDs da associação da tabela de rotas intra"
  value       = try(module.vpc[0].intra_route_table_association_ids, [])
}

output "intra_route_table_ids" {
  description = "Lista de IDs das tabelas de rotas intra"
  value       = try(module.vpc[0].intra_route_table_ids, [])
}

output "intra_subnet_arns" {
  description = "Lista de ARNs das sub-redes intra"
  value       = try(module.vpc[0].intra_subnet_arns, [])
}

output "intra_subnets" {
  description = "Lista de IDs das sub-redes intra"
  value       = try(module.vpc[0].intra_subnets, [])
}

output "intra_subnets_cidr_blocks" {
  description = "Lista de blocos CIDR das sub-redes intra"
  value       = try(module.vpc[0].intra_subnets_cidr_blocks, [])
}

output "private_route_table_association_ids" {
  description = "Lista de IDs da associação da tabela de rotas privadas"
  value       = try(module.vpc[0].private_route_table_association_ids, [])
}

output "private_route_table_ids" {
  description = "Lista de IDs das tabelas de rotas privadas"
  value       = try(module.vpc[0].private_route_table_ids, [])
}

output "private_subnet_arns" {
  description = "Lista de ARNs das sub-redes privadas"
  value       = try(module.vpc[0].private_subnet_arns, [])
}

output "private_subnets" {
  description = "Lista de IDs das sub-redes privadas"
  value       = try(module.vpc[0].private_subnets, [])
}

output "private_subnets_cidr_blocks" {
  description = "Lista de blocos CIDR das sub-redes privadas"
  value       = try(module.vpc[0].private_subnets_cidr_blocks, [])
}

output "public_route_table_association_ids" {
  description = "Lista de IDs da associação da tabela de rotas públicas"
  value       = try(module.vpc[0].public_route_table_association_ids, [])
}

output "public_route_table_ids" {
  description = "Lista de IDs das tabelas de rotas públicas"
  value       = try(module.vpc[0].public_route_table_ids, [])
}

output "public_subnet_arns" {
  description = "Lista de ARNs das sub-redes públicas"
  value       = try(module.vpc[0].public_subnet_arns, [])
}

output "public_subnets" {
  description = "Lista de IDs das sub-redes públicas"
  value       = try(module.vpc[0].public_subnets, [])
}

output "public_subnets_cidr_blocks" {
  description = "Lista de blocos CIDR das sub-redes públicas"
  value       = try(module.vpc[0].public_subnets_cidr_blocks, [])
}

output "vpc_name" {
  description = "O nome da VPC especificado como argumento para este módulo"
  value       = try(module.vpc[0].name, "")
}

output "vpc_arn" {
  description = "O ARN da VPC"
  value       = try(module.vpc[0].vpc_arn, "")
}

output "vpc_cidr_block" {
  description = "O bloco CIDR da VPC"
  value       = try(module.vpc[0].vpc_cidr_block, "")
}

output "vpc_enable_dns_hostnames" {
  description = "Se a VPC possui ou não suporte a nomes de host DNS"
  value       = try(module.vpc[0].vpc_enable_dns_hostnames, "")
}

output "default_vpc_enable_dns_support" {
  description = "Se a VPC Padrão possui ou não suporte a DNS"
  value       = try(module.vpc[0].default_vpc_enable_dns_support, "")
}

output "vpc_flow_log_destination_type" {
  description = "O tipo de destino para os VPC Flow Logs"
  value       = try(module.vpc[0].vpc_flow_log_destination_type, "")
}

output "vpc_id" {
  description = "O ID da VPC"
  value       = try(module.vpc[0].vpc_id, "")
}

output "vpc_main_route_table_id" {
  description = "O ID da tabela de rotas principal associada a esta VPC"
  value       = try(module.vpc[0].vpc_main_route_table_id, "")
}

output "vpc_owner_id" {
  description = "O ID da conta AWS proprietária da VPC"
  value       = try(module.vpc[0].vpc_owner_id, "")
}

output "vpc_flow_log_id" {
  description = "O ID do recurso Flow Log"
  value       = try(module.vpc[0].vpc_flow_log_id, "")
}

output "vpc_flow_log_destination_arn" {
  description = "O ARN do destino para os VPC Flow Logs"
  value       = try(module.vpc[0].vpc_flow_log_destination_arn, "")
}

output "vpc_flow_log_cloudwatch_iam_role_arn" {
  description = "O ARN da role IAM usada ao enviar logs para o grupo de logs do CloudWatch"
  value       = try(module.vpc[0].vpc_flow_log_cloudwatch_iam_role_arn, "")
}

output "public_internet_gateway_route_id" {
  description = "ID da rota do Internet Gateway."
  value       = try(module.vpc[0].public_internet_gateway_route_id, "")
}

output "public_internet_gateway_ipv6_route_id" {
  description = "ID da rota IPv6 do Internet Gateway."
  value       = try(module.vpc[0].public_internet_gateway_ipv6_route_id, "")
}

output "data_internet_gateway_route_id" {
  description = "ID da rota do Internet Gateway de dados."
  value       = try(module.vpc[0].database_internet_gateway_route_id, "")
}

output "data_nat_gateway_route_ids" {
  description = "Lista de IDs da rota do NAT Gateway de dados."
  value       = try(module.vpc[0].database_nat_gateway_route_ids, [])
}

output "data_ipv6_egress_route_id" {
  description = "ID da rota de saída IPv6 de dados."
  value       = try(module.vpc[0].database_ipv6_egress_route_id, "")
}

output "private_nat_gateway_route_ids" {
  description = "Lista de IDs da rota do NAT Gateway privado."
  value       = try(module.vpc[0].private_nat_gateway_route_ids, [])
}

output "private_ipv6_egress_route_ids" {
  description = "Lista de IDs da rota de saída IPv6 privada."
  value       = try(module.vpc[0].private_ipv6_egress_route_ids, [])
}

output "natgw_ids" {
  description = "Lista de IDs dos NAT Gateways"
  value       = try(module.vpc[0].natgw_ids, [])
}

output "igw_id" {
  description = "O ID do Internet Gateway"
  value       = try(module.vpc[0].igw_id, "")
}

output "igw_arn" {
  description = "O ARN do Internet Gateway"
  value       = try(module.vpc[0].igw_arn, "")
}

output "egress_only_internet_gateway_id" {
  description = "O ID do Internet Gateway somente de saída"
  value       = try(module.vpc[0].egress_only_internet_gateway_id, "")
}

output "cgw_ids" {
  description = "Lista de IDs do Customer Gateway"
  value       = try(module.vpc[0].cgw_ids, [])
}

output "cgw_arns" {
  description = "Lista de ARNs do Customer Gateway"
  value       = try(module.vpc[0].cgw_arns, [])
}

output "this_customer_gateway" {
  description = "Mapa de atributos do Customer Gateway"
  value       = try(module.vpc[0].this_customer_gateway, {})
}

output "vgw_id" {
  description = "O ID do VPN Gateway"
  value       = try(module.vpc[0].vgw_id, "")
}

output "vgw_arn" {
  description = "O ARN do VPN Gateway"
  value       = try(module.vpc[0].vgw_arn, "")
}

output "endpoints" {
  description = "Array contendo o objeto de recurso completo e os atributos de todos os endpoints criados"
  value       = aws_vpc_endpoint.this
}