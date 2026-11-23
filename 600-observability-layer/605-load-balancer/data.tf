data "aws_ssm_parameter" "security_group_id" {
  name = "/${module.workspace.environment}/openmetadata-sg/id"
}

data "aws_ssm_parameter" "ssm_param_name_asg" {
  name = "/${module.workspace.environment}/asg-openmetadata/name"
}
