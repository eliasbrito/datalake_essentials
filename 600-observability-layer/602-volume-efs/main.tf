######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

# data "aws_ssm_parameter" "vpc_id"{
#     name = "/${module.workspace.environment}/vpc/id"
# }
data "aws_ssm_parameter" "vpc_id" {
  name = "/${module.workspace.environment}/vpc/id"
}
data "aws_ssm_parameter" "private_subnet_0_id" {
  name = "/${module.workspace.environment}/private-subnet-0/id"
}
data "aws_ssm_parameter" "private_subnet_1_id" {
  name = "/${module.workspace.environment}/private-subnet-1/id"
}
data "aws_ssm_parameter" "private_subnet_2_id" {
  name = "/${module.workspace.environment}/private-subnet-2/id"
}
locals {
  private_subnets_list = nonsensitive(split(",", "${data.aws_ssm_parameter.private_subnet_0_id.value},${data.aws_ssm_parameter.private_subnet_1_id.value},${data.aws_ssm_parameter.private_subnet_2_id.value}"))
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
resource "aws_security_group" "efs_sg" {
  name        = "${module.workspace.organization}-sg-${var.prefix}-${module.workspace.environment}"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  description = "Security group for EFS openmetadata"
  tags        = { Name = var.prefix }

  lifecycle {
    ignore_changes = [
      name,
    ]
  }
}

resource "aws_security_group_rule" "ingress_efs_sg" {
  type              = "ingress"
  description       = "Allow NFS traffic from private subnets"
  from_port         = 2049
  to_port           = 2049
  protocol          = "tcp"
  cidr_blocks       = var.private_subnets_cidr_blocks
  security_group_id = aws_security_group.efs_sg.id
}

resource "aws_security_group_rule" "egress_efs_sg" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.efs_sg.id
}

######################################################################################################################
# ELASTIC FILE SYSTEM
######################################################################################################################

resource "aws_efs_file_system" "efs" {
  creation_token   = "${module.workspace.organization}-openmetadata-efs-${module.workspace.environment}"
  performance_mode = "generalPurpose"
  throughput_mode  = "bursting"
  encrypted        = "true"
  tags = {
    Name = "${module.workspace.organization}-efs-openmetadata-${module.workspace.environment}"
  }
}

resource "aws_efs_mount_target" "efs-mt" {
  for_each        = toset(local.private_subnets_list)
  file_system_id  = aws_efs_file_system.efs.id
  subnet_id       = each.value
  security_groups = [aws_security_group.efs_sg.id]
}

#######################################################################################################################
# Parameter
#######################################################################################################################
resource "aws_ssm_parameter" "efs-ssm" {
  name  = "/${module.workspace.environment}/openmetadata-efs/id"
  type  = "String"
  value = aws_efs_file_system.efs.id
}

resource "aws_ssm_parameter" "sg-ssm" {
  name  = "/${module.workspace.environment}/sg-openmetadata-efs/id"
  type  = "String"
  value = aws_security_group.efs_sg.id
}