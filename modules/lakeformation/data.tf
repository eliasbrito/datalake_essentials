<<<<<<< HEAD
data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}
data "aws_ssm_parameter" "support_bucket_arn" {
  name = "/${terraform.workspace}/support-bucket/arn"
}
data "aws_ssm_parameter" "raw_bucket_arn" {
  name = "/${terraform.workspace}/raw-bucket/arn"
}
data "aws_ssm_parameter" "cleaned_bucket_arn" {
  name = "/${terraform.workspace}/cleaned-bucket/arn"
}
data "aws_ssm_parameter" "curated_bucket_arn" {
  name = "/${terraform.workspace}/curated-bucket/arn"
}
data "aws_ssm_parameter" "cleaned_crawler_role_arn" {
  name = "/${terraform.workspace}/cleaned-crawler-role/arn"
}
data "aws_ssm_parameter" "curated_crawler_role_arn" {
  name = "/${terraform.workspace}/curated-crawler-role/arn"
}
data "aws_ssm_parameter" "job_raw_to_cleaned_role_arn" {
  name = "/${terraform.workspace}/job-raw-to-cleaned-role/arn"
}
data "aws_ssm_parameter" "job_cleaned_to_curated_role_arn" {
  name = "/${terraform.workspace}/job-cleaned-to-curated-role/arn"
}
data "aws_ssm_parameter" "quicksight_role_arn" {
  name = "/${terraform.workspace}/quicksight-role/arn"
}
data "aws_ssm_parameter" "cleaned_database_name" {
  name = "/${terraform.workspace}/cleaned-database/name"
}
data "aws_ssm_parameter" "curated_database_name" {
  name = "/${terraform.workspace}/curated-database/name"
=======
data "aws_ssm_parameter" "support_bucket_arn" {
  name = "/${module.workspace.environment}/support-bucket/arn"
}
data "aws_ssm_parameter" "raw_bucket_arn" {
  name = "/${module.workspace.environment}/raw-bucket/arn"
}
data "aws_ssm_parameter" "cleaned_bucket_arn" {
  name = "/${module.workspace.environment}/cleaned-bucket/arn"
}
data "aws_ssm_parameter" "curated_bucket_arn" {
  name = "/${module.workspace.environment}/curated-bucket/arn"
}
data "aws_ssm_parameter" "cleaned_crawler_role_arn" {
  name = "/${module.workspace.environment}/cleaned-crawler-role/arn"
}
data "aws_ssm_parameter" "curated_crawler_role_arn" {
  name = "/${module.workspace.environment}/curated-crawler-role/arn"
}
data "aws_ssm_parameter" "job_raw_to_cleaned_role_arn" {
  name = "/${module.workspace.environment}/job-raw-to-cleaned-role/arn"
}
data "aws_ssm_parameter" "job_cleaned_to_curated_role_arn" {
  name = "/${module.workspace.environment}/job-cleaned-to-curated-role/arn"
}
data "aws_ssm_parameter" "quicksight_role_arn" {
  name = "/${module.workspace.environment}/quicksight-role/arn"
}
data "aws_ssm_parameter" "cleaned_database_name" {
  name = "/${module.workspace.environment}/cleaned-database/name"
}
data "aws_ssm_parameter" "curated_database_name" {
  name = "/${module.workspace.environment}/curated-database/name"
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
}