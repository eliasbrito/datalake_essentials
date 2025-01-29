#############################################################################################
## Locals Block
#############################################################################################

locals {
  private_subnet_tags = merge({
    "${var.organization}/tier" = "private"
    },
    var.private_subnet_tags
  )

  public_subnet_tags = merge({
    "${var.organization}/tier" = "public"
    },
    var.public_subnet_tags
  )

  data_subnet_tags = merge({
    "${var.organization}/tier" = "data"
    },
    var.data_subnet_tags
  )

  intra_subnet_tags = merge({
    "${var.organization}/tier" = "intra"
    },
    var.intra_subnet_tags
  )

  intra_subnet_tags_eks = merge({
    "kubernetes.io/cluster/${var.cluster_name}" = "shared"
    "kubernetes.io/role/elb"                    = "1"
  }, local.intra_subnet_tags)

  private_subnet_tags_eks = merge({
    "kubernetes.io/cluster/${var.cluster_name}" = "shared"
    "kubernetes.io/role/elb"                    = "1"
  }, local.private_subnet_tags)

  public_subnet_tags_eks = merge({
    "kubernetes.io/cluster/${var.cluster_name}" = "shared"
    "kubernetes.io/role/elb"                    = "1"
  }, local.public_subnet_tags)

  data_subnet_tags_eks = merge({
    "kubernetes.io/cluster/${var.cluster_name}" = "shared"
    "kubernetes.io/role/elb"                    = "1"
  }, local.data_subnet_tags)

  default_security_group_tags = merge({
    "Resource" = "Vpc"
  })

  vpc_id              = var.create_vpc ? module.vpc[0].vpc_id : var.vpc_id
  security_group_ids  = var.create_vpc ? coalescelist(var.endpoint_security_group_ids, local.vpc_security_group) : var.endpoint_security_group_ids
  endpoint_subnet_ids = var.create_vpc ? coalescelist(var.endpoint_subnet_ids, local.private_subnets_ids) : var.endpoint_subnet_ids
  enable_nat_gateway  = var.acess_internet ? var.enable_nat_gateway : false
  final_cidr          = var.enable_auto_subnets ? try(tonumber(split("/", var.cidr)[1]), 0) : 0
  public_cidr = local.final_cidr > 0 ? (
    local.final_cidr <= 24 ? 3 : (
      local.final_cidr == 25 ? 2 : (
        local.final_cidr == 26 ? 1 : 3
      )
    )
  ) : 0

  private_cidr = local.final_cidr > 0 ? (
    local.final_cidr <= 24 ? 4 : (
      local.final_cidr == 25 ? 3 : (
        local.final_cidr == 26 ? 2 : 4
      )
    )
  ) : 0

  data_cidr = local.final_cidr > 0 ? (
    local.final_cidr < 24 ? 5 : local.private_cidr
  ) : 0
  subnet_cidr = local.final_cidr > 0 ? (
    local.final_cidr < 24 ? (
      cidrsubnets(var.cidr,
        local.public_cidr, local.public_cidr, local.public_cidr,
        local.private_cidr, local.private_cidr, local.private_cidr,
      local.data_cidr, local.data_cidr, local.data_cidr)
      ) : (
      cidrsubnets(var.cidr,
        local.public_cidr, local.public_cidr,
        local.private_cidr, local.private_cidr,
        local.data_cidr, local.data_cidr
      )
    )
  ) : []
  slice_1         = var.enable_auto_subnets && var.create_vpc ? local.final_cidr < 24 ? slice(local.subnet_cidr, 0, 3) : slice(local.subnet_cidr, 0, 2) : []
  slice_2         = var.enable_auto_subnets && var.create_vpc ? local.final_cidr < 24 ? slice(local.subnet_cidr, 3, 6) : slice(local.subnet_cidr, 2, 4) : []
  slice_3         = var.enable_auto_subnets && var.create_vpc ? local.final_cidr < 24 ? slice(local.subnet_cidr, 6, 9) : try(slice(local.subnet_cidr, 4, 6), []) : []
  public_subnets  = var.acess_internet && var.create_vpc ? coalescelist(var.public_subnets, local.slice_1) : []
  private_subnets = var.create_vpc ? coalescelist(var.private_subnets, local.slice_2) : []
  data_subnets    = var.create_vpc ? coalescelist(var.data_subnets, local.slice_3) : []
  intra_subnets   = !var.acess_internet && var.create_vpc ? coalescelist(var.intra_subnets, local.slice_1) : []

  max_subnet_length = max(
    length(local.private_subnets),
    length(local.data_subnets),
  )

  # nat_gateway_count = var.single_nat_gateway ? 1 : var.one_nat_gateway_per_az ? length(var.azs) : local.max_subnet_length

  vpc_security_group = var.create_vpc ? [coalesce(module.vpc[0].default_vpc_default_security_group_id, module.vpc[0].default_security_group_id)] : []

  private_subnets_ids = var.create_vpc ? length(module.vpc[0].private_subnets) < length(module.vpc[0].azs) ? module.vpc[0].private_subnets : slice(module.vpc[0].private_subnets, 0, (length(module.vpc[0].azs))) : []

  endpoints = var.create_endpoint ? var.endpoints : tomap({})
}

#############################################################################################
## Module Block
#############################################################################################
module "vpc" {
  source     = "terraform-aws-modules/vpc/aws"
  version    = "~> 3.0"
  count      = var.create_vpc ? 1 : 0
  create_vpc = var.create_vpc
  name       = var.vpc_name
  cidr       = var.cidr
  azs        = var.azs

  enable_nat_gateway     = var.enable_eks_config && var.acess_internet ? true : local.enable_nat_gateway
  single_nat_gateway     = var.single_nat_gateway
  one_nat_gateway_per_az = var.one_nat_gateway_per_az
  reuse_nat_ips          = var.reuse_nat_ips
  external_nat_ip_ids    = var.external_nat_ip_ids

  enable_dns_hostnames = var.enable_dns_hostnames
  enable_dns_support   = var.enable_dns_support

  manage_default_network_acl = var.manage_default_network_acl

  private_subnet_suffix         = var.private_subnet_suffix
  private_subnets               = local.private_subnets
  private_dedicated_network_acl = var.private_dedicated_network_acl
  private_inbound_acl_rules     = var.private_inbound_acl_rules
  private_outbound_acl_rules    = var.private_outbound_acl_rules
  private_subnet_tags           = var.enable_eks_config ? local.private_subnet_tags_eks : local.private_subnet_tags

  public_subnet_suffix         = var.acess_internet ? var.public_subnet_suffix : ""
  public_subnets               = var.acess_internet ? local.public_subnets : []
  public_dedicated_network_acl = var.public_dedicated_network_acl
  public_inbound_acl_rules     = var.public_inbound_acl_rules
  public_outbound_acl_rules    = var.public_outbound_acl_rules
  public_subnet_tags           = var.enable_eks_config ? local.public_subnet_tags_eks : local.public_subnet_tags

  intra_subnet_suffix         = var.acess_internet ? "" : var.intra_subnet_suffix
  intra_subnets               = var.acess_internet ? [] : local.intra_subnets
  intra_dedicated_network_acl = var.intra_dedicated_network_acl
  intra_inbound_acl_rules     = var.intra_inbound_acl_rules
  intra_outbound_acl_rules    = var.intra_outbound_acl_rules
  intra_subnet_tags           = var.enable_eks_config ? local.intra_subnet_tags_eks : local.intra_subnet_tags

  database_subnet_suffix         = var.data_subnet_suffix
  database_subnets               = local.data_subnets
  database_dedicated_network_acl = var.data_dedicated_network_acl
  database_inbound_acl_rules     = var.data_inbound_acl_rules
  database_outbound_acl_rules    = var.data_outbound_acl_rules
  database_subnet_tags           = var.enable_eks_config ? local.data_subnet_tags_eks : local.data_subnet_tags

  create_database_subnet_group = var.create_data_subnet_group

  manage_default_security_group  = var.manage_default_security_group
  default_security_group_ingress = var.default_security_group_ingress
  default_security_group_egress  = var.default_security_group_egress
  default_security_group_tags    = local.default_security_group_tags
  default_security_group_name    = "security-group-default"

  enable_flow_log = var.enable_flow_log

  flow_log_destination_type = var.flow_log_destination_type
  flow_log_traffic_type     = var.flow_log_traffic_type
  flow_log_destination_arn  = var.flow_log_destination_arn

  create_flow_log_cloudwatch_log_group            = var.create_flow_log_cloudwatch_log_group
  create_flow_log_cloudwatch_iam_role             = var.create_flow_log_cloudwatch_iam_role
  flow_log_max_aggregation_interval               = var.flow_log_max_aggregation_interval
  flow_log_cloudwatch_iam_role_arn                = var.flow_log_cloudwatch_iam_role_arn
  flow_log_cloudwatch_log_group_name_prefix       = var.flow_log_cloudwatch_log_group_name_prefix
  flow_log_cloudwatch_log_group_retention_in_days = var.flow_log_cloudwatch_log_group_retention_in_days
  flow_log_cloudwatch_log_group_kms_key_id        = var.flow_log_cloudwatch_log_group_kms_key_id
  vpc_flow_log_tags                               = var.vpc_flow_log_tags

  tags     = var.tags
  vpc_tags = var.vpc_tags
}


################################################################################
# Endpoint(s)
################################################################################

data "aws_vpc_endpoint_service" "this" {
  for_each = local.endpoints

  service      = lookup(each.value, "service", null)
  service_name = lookup(each.value, "service_name", null)

  filter {
    name   = "service-type"
    values = [lookup(each.value, "service_type", "Interface")]
  }
  depends_on = [module.vpc]
}

resource "aws_vpc_endpoint" "this" {
  for_each = local.endpoints

  vpc_id            = local.vpc_id
  service_name      = data.aws_vpc_endpoint_service.this[each.key].service_name
  vpc_endpoint_type = lookup(each.value, "service_type", "Interface")
  auto_accept       = lookup(each.value, "auto_accept", null)

  security_group_ids  = lookup(each.value, "service_type", "Interface") == "Interface" ? distinct(concat(local.security_group_ids, lookup(each.value, "security_group_ids", []))) : null
  subnet_ids          = lookup(each.value, "service_type", "Interface") == "Interface" ? distinct(concat(local.endpoint_subnet_ids, lookup(each.value, "subnet_ids", []))) : null
  route_table_ids     = lookup(each.value, "service_type", "Interface") == "Gateway" ? lookup(each.value, "route_table_ids", null) : null
  policy              = lookup(each.value, "policy", null)
  private_dns_enabled = lookup(each.value, "service_type", "Interface") == "Interface" ? lookup(each.value, "private_dns_enabled", null) : null

  tags = merge(var.tags, lookup(each.value, "tags", {}))

  timeouts {
    create = lookup(var.timeouts_endpoint, "create", "10m")
    update = lookup(var.timeouts_endpoint, "update", "10m")
    delete = lookup(var.timeouts_endpoint, "delete", "10m")
  }
  depends_on = [module.vpc]
}