data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "curated_database_name" {
<<<<<<< HEAD
  name  = "/${terraform.workspace}/curated-database/name"
}

data "aws_ssm_parameter" "ssm_param_curated_bucket_arn" {
  name      = "/${terraform.workspace}/curated-bucket/arn"
  
=======
  name = "/${module.workspace.environment}/curated-database/name"
}

data "aws_ssm_parameter" "ssm_param_curated_bucket_arn" {
  name = "/${module.workspace.environment}/curated-bucket/arn"

>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
}
data "aws_ssm_parameter" "ssm_param_support_bucket_arn" {
  name = "/${terraform.workspace}/support-bucket/arn"
}
data "aws_ssm_parameter" "ssm_param_support_bucket_name" {
  name = "/${terraform.workspace}/support-bucket/name"
}