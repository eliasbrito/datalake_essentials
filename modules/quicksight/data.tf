data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "curated_database_name" {
  name  = "/${terraform.workspace}/curated-database/name"
}

data "aws_ssm_parameter" "ssm_param_curated_bucket_arn" {
  name      = "/${terraform.workspace}/curated-bucket/arn"
  
}
data "aws_ssm_parameter" "ssm_param_support_bucket_arn" {
  name = "/${terraform.workspace}/support-bucket/arn"
}
data "aws_ssm_parameter" "ssm_param_support_bucket_name" {
  name = "/${terraform.workspace}/support-bucket/name"
}