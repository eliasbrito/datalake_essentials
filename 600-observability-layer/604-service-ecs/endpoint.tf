#------------------------------------------------------------------------------
# Endpoints VPC
#------------------------------------------------------------------------------


resource "aws_vpc_endpoint" "ecr" {
  count             = var.exist_nat_gateway != "yes" ? 1 : 0
  vpc_id            = data.aws_ssm_parameter.vpc_id.value
  service_name      = "com.amazonaws.${var.aws_region}.ecr.api" # comentário do Elias: Tenho que colocar a região como variável
  vpc_endpoint_type = "Interface"

  security_group_ids = [
    "${data.aws_ssm_parameter.security_group_id.value}",
  ]
  subnet_ids          = [data.aws_ssm_parameter.private_subnet_0_id.value, data.aws_ssm_parameter.private_subnet_1_id.value, data.aws_ssm_parameter.private_subnet_2_id.value]
  private_dns_enabled = true
}

resource "aws_vpc_endpoint" "ecs_agent" {
  count             = var.exist_nat_gateway != "yes" ? 1 : 0
  vpc_id            = data.aws_ssm_parameter.vpc_id.value
  service_name      = "com.amazonaws.${var.aws_region}.ecs-agent" # comentário do Elias: Tenho que colocar a região como variável
  vpc_endpoint_type = "Interface"

  security_group_ids = [
    "${data.aws_ssm_parameter.security_group_id.value}",
  ]
  subnet_ids          = [data.aws_ssm_parameter.private_subnet_0_id.value, data.aws_ssm_parameter.private_subnet_1_id.value, data.aws_ssm_parameter.private_subnet_2_id.value]
  private_dns_enabled = true
}

resource "aws_vpc_endpoint" "ecs_telemetry" {
  count             = var.exist_nat_gateway != "yes" ? 1 : 0
  vpc_id            = data.aws_ssm_parameter.vpc_id.value
  service_name      = "com.amazonaws.${var.aws_region}.ecs-telemetry" # comentário do Elias: Tenho que colocar a região como variável
  vpc_endpoint_type = "Interface"

  security_group_ids = [
    "${data.aws_ssm_parameter.security_group_id.value}",
  ]
  subnet_ids          = [data.aws_ssm_parameter.private_subnet_0_id.value, data.aws_ssm_parameter.private_subnet_1_id.value, data.aws_ssm_parameter.private_subnet_2_id.value]
  private_dns_enabled = true
}

resource "aws_vpc_endpoint" "logs" {
  count             = var.exist_nat_gateway != "yes" ? 1 : 0
  vpc_id            = data.aws_ssm_parameter.vpc_id.value
  service_name      = "com.amazonaws.${var.aws_region}.logs" # comentário do Elias: Tenho que colocar a região como variável
  vpc_endpoint_type = "Interface"

  security_group_ids = [
    "${data.aws_ssm_parameter.security_group_id.value}",
  ]
  subnet_ids          = [data.aws_ssm_parameter.private_subnet_0_id.value, data.aws_ssm_parameter.private_subnet_1_id.value, data.aws_ssm_parameter.private_subnet_2_id.value]
  private_dns_enabled = true
}

resource "aws_vpc_endpoint" "ecr_dkr" {
  count             = var.exist_nat_gateway != "yes" ? 1 : 0
  vpc_id            = data.aws_ssm_parameter.vpc_id.value
  service_name      = "com.amazonaws.${var.aws_region}.ecr.dkr" # comentário do Elias: Tenho que colocar a região como variável
  vpc_endpoint_type = "Interface"

  security_group_ids = [
    "${data.aws_ssm_parameter.security_group_id.value}",
  ]
  subnet_ids          = [data.aws_ssm_parameter.private_subnet_0_id.value, data.aws_ssm_parameter.private_subnet_1_id.value, data.aws_ssm_parameter.private_subnet_2_id.value]
  private_dns_enabled = true
}

resource "aws_vpc_endpoint" "ecs" {
  count             = var.exist_nat_gateway != "yes" ? 1 : 0
  vpc_id            = data.aws_ssm_parameter.vpc_id.value
  service_name      = "com.amazonaws.${var.aws_region}.ecs" # comentário do Elias: Tenho que colocar a região como variável
  vpc_endpoint_type = "Interface"

  security_group_ids = [
    "${data.aws_ssm_parameter.security_group_id.value}",
  ]
  subnet_ids          = [data.aws_ssm_parameter.private_subnet_0_id.value, data.aws_ssm_parameter.private_subnet_1_id.value, data.aws_ssm_parameter.private_subnet_2_id.value]
  private_dns_enabled = true
}