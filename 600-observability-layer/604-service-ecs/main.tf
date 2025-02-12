#------------------------------------------------------------------------------
# Input
#------------------------------------------------------------------------------
data "aws_ssm_parameter" "vpc_id" {
  name = "/${module.workspace.environment}/vpc/id"
}
data "aws_ssm_parameter" "ssm_param_security_group_efs" {
  name = "/${module.workspace.environment}/sg-openmetadata-efs/id"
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
data "aws_ssm_parameter" "ssm_param_elastic_file_system" {
  name = "/${module.workspace.environment}/openmetadata-efs/id"
}
data "aws_ssm_parameter" "private_route_table" {
  name = "/${module.workspace.environment}/route-table-private/id"
}
data "aws_ssm_parameter" "rds_postgres_db_name" {
  name = "/${module.workspace.environment}/rds_postgres/db_name"
}
data "aws_ssm_parameter" "rds_postgres_endpoint" {
  name = "/${module.workspace.environment}/rds_postgres/endpoint"
}
data "aws_ssm_parameter" "rds_secret_id" {
  name = "/${module.workspace.environment}/rds/secret-id"
}
data "aws_secretsmanager_secret_version" "rds_secrets" {
  secret_id = data.aws_ssm_parameter.rds_secret_id.value
}
data "aws_ssm_parameter" "security_group_id" {
  name = "/${module.workspace.environment}/openmetadata-sg/id"
}
data "aws_caller_identity" "current" {}

locals {
  secret_data = jsondecode(data.aws_secretsmanager_secret_version.rds_secrets.secret_string)
}
locals {
  secret_user = local.secret_data["username"]
  secret_pass = local.secret_data["password"]
  rds_db_host = data.aws_ssm_parameter.rds_postgres_endpoint.value
  rds_db_name = data.aws_ssm_parameter.rds_postgres_db_name.value
}

resource "aws_ssm_parameter" "auto_scalling_group_id" {
  name  = "/${module.workspace.environment}/asg-openmetadata/name"
  value = aws_autoscaling_group.auto_scalling_group.name
  type  = "String"
}
