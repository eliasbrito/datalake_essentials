######################################################################################################################
# LOCALS
######################################################################################################################
locals {
  name = "${module.workspace.organization}-${var.name}-${module.workspace.environment}"
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
module "vpc" {
  source               = "../../modules/terraform-aws-vpc/"
  vpc_name             = local.name
  organization         = module.workspace.organization
  cidr                 = var.cidr
  enable_nat_gateway   = false #trocado para false para teste de deploy
  single_nat_gateway   = false #trocado para false para teste de deploy
  enable_dns_hostnames = true 

  azs = var.azs
}

module "endpoint" {
  source          = "../../modules/terraform-aws-vpc/"
  create_vpc      = false
  create_endpoint = true
  vpc_id          = module.vpc.vpc_id
  endpoints = {
    s3 = {
      service         = "s3"
      auto_accept     = true
      service_type    = "Gateway"
      route_table_ids = module.vpc.private_route_table_ids
      tags            = { Name = "s3-vpc-${local.name}-endpoint" }
    }
  }
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "data_subnets" {
  count      = 3
  name       = "/${terraform.workspace}/data-subnet-${count.index}/id"
  value      = module.vpc.data_subnets[count.index]
  type       = "String"
  depends_on = [
    module.vpc
  ]
}

resource "aws_ssm_parameter" "subnets_az" {
  count      = 3
  name       = "/${terraform.workspace}/subnet-${count.index}/az"
  value      = module.vpc.azs[count.index]
  type       = "String"
  depends_on = [
    module.vpc
  ]
}

resource "aws_ssm_parameter" "public_subnets" {
  count      = 3
  name       = "/${terraform.workspace}/public-subnet-${count.index}/id"
  value      = module.vpc.public_subnets[count.index]
  type       = "String"
  depends_on = [
    module.vpc
  ]
}

resource "aws_ssm_parameter" "private_subnets" {
  count      = 3
  name       = "/${terraform.workspace}/private-subnet-${count.index}/id"
  value      = module.vpc.private_subnets[count.index]
  type       = "String"
  depends_on = [
    module.vpc
  ]
}

resource "aws_ssm_parameter" "vpc" {
  name       = "/${terraform.workspace}/vpc/id"
  value      = module.vpc.vpc_id
  type       = "String"
  depends_on = [
    module.vpc
  ]
}

resource "aws_ssm_parameter" "route_table_private_id" {
  name  = "/${terraform.workspace}/route-table-private/id"
  value = module.vpc.private_route_table_ids[0]
  type  = "String"
  depends_on = [
    module.vpc
  ]
}