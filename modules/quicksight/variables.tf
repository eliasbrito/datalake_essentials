variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}
variable "organization_prefix" {
    type = string
    default  = "datalake-foundation"
}

variable "role_quicksight" {
  type = string
  default = "aws-quicksight-service-role-v0"
}

variable "aws_data_catalog" {
  type = string
  default = "AwsDataCatalog"
  
}
variable "athena_workgroup_name" {}

variable "athena_output" {}

variable "group_prefix" {}

variable "member_name" {}

variable "account_id" {}

variable "table_schema_dataset"{}

variable "athena_table" {}