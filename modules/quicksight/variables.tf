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

variable "permissions_datasource" {
  type = list(string)
  default = [
        "quicksight:DeleteDataSource",
        "quicksight:DescribeDataSource",
        "quicksight:DescribeDataSourcePermissions",
        "quicksight:PassDataSource",
        "quicksight:UpdateDataSource",
        "quicksight:UpdateDataSourcePermissions",
    ]
  
}

variable "permissions_dataset" {
  type = list(string)
  default = [
          "quicksight:PassDataSet",
          "quicksight:DescribeIngestion",
          "quicksight:CreateIngestion",
          "quicksight:UpdateDataSet",
          "quicksight:DeleteDataSet",
          "quicksight:DescribeDataSet",
          "quicksight:CancelIngestion",
          "quicksight:DescribeDataSetPermissions",
          "quicksight:ListIngestions",
          "quicksight:UpdateDataSetPermissions",
        ]
  
}

variable "athena_workgroup_name" {
  description = "The athena workgroup"
  type  = string
  default = "athena-workgroup"
}


variable "athena_output" {
  type = string
  description = "Folder to save results of athena"
  default = "aws-athena-query-results"
}

variable "group_prefix" {}

variable "member_name" {}

variable "account_id" {}

variable "table_schema_dataset"{}

variable "athena_table" {
  description = "Table for connection in quicksight"
  default = "curated"
}