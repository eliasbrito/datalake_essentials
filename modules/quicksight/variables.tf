variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}
variable "organization_prefix" {
    type = string
    default  = "datalake-template"
}

variable "athena_workgroup_name" {}


variable "support_bucket_prefix" {}

variable "athena_output" {}

variable "group_prefix" {}

variable "member_name" {}

variable "role_quicksight" {
  type = string
  default = "aws-quicksight-service-role-v0"
}

variable "account_id" {}

variable "table_schema_dataset"{}

data "aws_ssm_parameter" "curated_crawler_name" {
  name  = "/${module.workspace.environment}/curated-crawler/name"
}

data "aws_ssm_parameter" "ssm_param_curated_bucket_arn" {
  name      = "/${module.workspace.environment}/curated-bucket/arn"
  
}
variable "athena_table" {}