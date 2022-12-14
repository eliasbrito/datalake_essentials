
data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

#data "aws_ssm_parameter" "ssm_param_support_bucket_arn" {
#  name = "/${module.workspace.environment}/support-bucket/arn"
#}

#data "aws_ssm_parameter" "ssm_param_support_bucket" {
#  name = "/${module.workspace.environment}/support-bucket/name"
#}