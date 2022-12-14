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

