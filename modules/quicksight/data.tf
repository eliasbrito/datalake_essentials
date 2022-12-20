data "aws_ssm_parameter" "curated_crawler_name" {
  name  = "/${module.workspace.environment}/curated-crawler/name"
}

data "aws_ssm_parameter" "ssm_param_curated_bucket_arn" {
  name      = "/${module.workspace.environment}/curated-bucket/arn"
  
}
data "aws_ssm_parameter" "ssm_param_support_bucket_arn" {
  name = "/${module.workspace.environment}/support-bucket/arn"
}
data "aws_ssm_parameter" "ssm_param_support_bucket_name" {
  name = "/${module.workspace.environment}/support-bucket/name"
}