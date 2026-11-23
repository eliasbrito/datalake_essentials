output "azs" {
  description = "A list of availability zones specified as argument to this module"
  value       = try(module.vpc[0].azs, "")
}

output "data_route_table_association_ids" {
  description = "List of IDs of the data route table association"
  value       = try(module.vpc[0].database_route_table_association_ids, [])
}

output "data_route_table_ids" {
  description = "List of IDs of data route tables"
  value       = try(module.vpc[0].database_route_table_ids, [])
}

output "data_subnet_arns" {
  description = "List of ARNs of data subnets"
  value       = try(module.vpc[0].database_subnet_arns, [])
}

output "data_subnet_group" {
  description = "ID of data subnet group"
  value       = try(module.vpc[0].database_subnet_group, [])
}

output "data_subnet_group_name" {
  description = "Name of data subnet group.This subnet group name is the same name this vpc."
  value       = try(module.vpc[0].name, "")
}

output "data_subnets" {
  description = "List of IDs of data subnets"
  value       = try(module.vpc[0].database_subnets, [])
}

output "data_subnets_cidr_blocks" {
  description = "List of cidr_blocks of data subnets"
  value       = try(module.vpc[0].database_subnets_cidr_blocks, [])
}

output "default_vpc_default_network_acl_id" {
  description = "The ID of the default network ACL of the Default VPC"
  value       = try(module.vpc[0].default_vpc_default_network_acl_id, "")
}

output "default_vpc_default_route_table_id" {
  description = "The ID of the default route table of the Default VPC"
  value       = try(module.vpc[0].default_vpc_default_route_table_id, "")
}

output "default_vpc_default_security_group_id" {
  description = "The ID of the security group created by default on Default VPC creation"
  value       = try(module.vpc[0].default_vpc_default_security_group_id, "")
}

output "default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = try(module.vpc[0].default_security_group_id, "")
}

output "intra_route_table_association_ids" {
  description = "List of IDs of the intra route table association"
  value       = try(module.vpc[0].intra_route_table_association_ids, [])
}

output "intra_route_table_ids" {
  description = "List of IDs of intra route tables"
  value       = try(module.vpc[0].intra_route_table_ids, [])
}

output "intra_subnet_arns" {
  description = "List of ARNs of intra subnets"
  value       = try(module.vpc[0].intra_subnet_arns, [])
}

output "intra_subnets" {
  description = "List of IDs of intra subnets"
  value       = try(module.vpc[0].intra_subnets, [])
}

output "intra_subnets_cidr_blocks" {
  description = "List of cidr_blocks of intra subnets"
  value       = try(module.vpc[0].intra_subnets_cidr_blocks, [])
}

output "private_route_table_association_ids" {
  description = "List of IDs of the private route table association"
  value       = try(module.vpc[0].private_route_table_association_ids, [])
}

output "private_route_table_ids" {
  description = "List of IDs of private route tables"
  value       = try(module.vpc[0].private_route_table_ids, [])
}

output "private_subnet_arns" {
  description = "List of ARNs of private subnets"
  value       = try(module.vpc[0].private_subnet_arns, [])
}

output "private_subnets" {
  description = "List of IDs of private subnets"
  value       = try(module.vpc[0].private_subnets, [])
}

output "private_subnets_cidr_blocks" {
  description = "List of cidr_blocks of private subnets"
  value       = try(module.vpc[0].private_subnets_cidr_blocks, [])
}

output "public_route_table_association_ids" {
  description = "List of IDs of the public route table association"
  value       = try(module.vpc[0].public_route_table_association_ids, [])
}

output "public_route_table_ids" {
  description = "List of IDs of public route tables"
  value       = try(module.vpc[0].public_route_table_ids, [])
}

output "public_subnet_arns" {
  description = "List of ARNs of public subnets"
  value       = try(module.vpc[0].public_subnet_arns, [])
}

output "public_subnets" {
  description = "List of IDs of public subnets"
  value       = try(module.vpc[0].public_subnets, [])
}

output "public_subnets_cidr_blocks" {
  description = "List of cidr_blocks of public subnets"
  value       = try(module.vpc[0].public_subnets_cidr_blocks, [])
}

output "vpc_name" {
  description = "The name of the VPC specified as argument to this module"
  value       = try(module.vpc[0].name, "")
}

output "vpc_arn" {
  description = "The ARN of the VPC"
  value       = try(module.vpc[0].vpc_arn, "")
}

output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = try(module.vpc[0].vpc_cidr_block, "")
}

output "vpc_enable_dns_hostnames" {
  description = "Whether or not the VPC has DNS hostname support"
  value       = try(module.vpc[0].vpc_enable_dns_hostnames, "")
}

output "default_vpc_enable_dns_support" {
  description = "Whether or not the Default VPC has DNS support"
  value       = try(module.vpc[0].default_vpc_enable_dns_support, "")
}

output "vpc_flow_log_destination_type" {
  description = "The type of the destination for VPC Flow Logs"
  value       = try(module.vpc[0].vpc_flow_log_destination_type, "")
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = try(module.vpc[0].vpc_id, "")
}

output "vpc_main_route_table_id" {
  description = "The ID of the main route table associated with this VPC"
  value       = try(module.vpc[0].vpc_main_route_table_id, "")
}

output "vpc_owner_id" {
  description = "The ID of the AWS account that owns the VPC"
  value       = try(module.vpc[0].vpc_owner_id, "")
}

output "vpc_flow_log_id" {
  description = "The ID of the Flow Log resource"
  value       = try(module.vpc[0].vpc_flow_log_id, "")
}

output "vpc_flow_log_destination_arn" {
  description = "The ARN of the destination for VPC Flow Logs"
  value       = try(module.vpc[0].vpc_flow_log_destination_arn, "")
}

output "vpc_flow_log_cloudwatch_iam_role_arn" {
  description = "The ARN of the IAM role used when pushing logs to Cloudwatch log group"
  value       = try(module.vpc[0].vpc_flow_log_cloudwatch_iam_role_arn, "")
}

output "public_internet_gateway_route_id" {
  description = "ID of the internet gateway route."
  value       = try(module.vpc[0].public_internet_gateway_route_id, "")
}

output "public_internet_gateway_ipv6_route_id" {
  description = "ID of the IPv6 internet gateway route."
  value       = try(module.vpc[0].public_internet_gateway_ipv6_route_id, "")
}

output "data_internet_gateway_route_id" {
  description = "ID of the data internet gateway route."
  value       = try(module.vpc[0].database_internet_gateway_route_id, "")
}

output "data_nat_gateway_route_ids" {
  description = "List of IDs of the data nat gateway route."
  value       = try(module.vpc[0].database_nat_gateway_route_ids, [])
}

output "data_ipv6_egress_route_id" {
  description = "ID of the data IPv6 egress route."
  value       = try(module.vpc[0].database_ipv6_egress_route_id, "")
}

output "private_nat_gateway_route_ids" {
  description = "List of IDs of the private nat gateway route."
  value       = try(module.vpc[0].private_nat_gateway_route_ids, [])
}

output "private_ipv6_egress_route_ids" {
  description = "List of IDs of the ipv6 egress route."
  value       = try(module.vpc[0].private_ipv6_egress_route_ids, [])
}

output "natgw_ids" {
  description = "List of NAT Gateway IDs"
  value       = try(module.vpc[0].natgw_ids, [])
}

output "igw_id" {
  description = "The ID of the Internet Gateway"
  value       = try(module.vpc[0].igw_id, "")
}

output "igw_arn" {
  description = "The ARN of the Internet Gateway"
  value       = try(module.vpc[0].igw_arn, "")
}

output "egress_only_internet_gateway_id" {
  description = "The ID of the egress only Internet Gateway"
  value       = try(module.vpc[0].egress_only_internet_gateway_id, "")
}

output "cgw_ids" {
  description = "List of IDs of Customer Gateway"
  value       = try(module.vpc[0].cgw_ids, [])
}

output "cgw_arns" {
  description = "List of ARNs of Customer Gateway"
  value       = try(module.vpc[0].cgw_arns, [])
}

output "this_customer_gateway" {
  description = "Map of Customer Gateway attributes"
  value       = try(module.vpc[0].this_customer_gateway, {})
}

output "vgw_id" {
  description = "The ID of the VPN Gateway"
  value       = try(module.vpc[0].vgw_id, "")
}

output "vgw_arn" {
  description = "The ARN of the VPN Gateway"
  value       = try(module.vpc[0].vgw_arn, "")
}

output "endpoints" {
  description = "Array containing the full resource object and attributes for all endpoints created"
  value       = aws_vpc_endpoint.this
}
