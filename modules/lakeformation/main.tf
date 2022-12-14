locals {
  export_attributes = ["arn", "name"]
}
# ######################################################################################################################
# # THE MODULE BLOCK 
# ######################################################################################################################
module "workspace" {
    source         = "../workspace"
    workspace_name = terraform.workspace
}
# ######################################################################################################################
# # THE DATA SOURCE BLOCK 
# ######################################################################################################################
data "aws_caller_identity" "current" {}
# ######################################################################################################################
# # REGISTERING S3 BUCKETS TO LAKEFORMATION
# ######################################################################################################################
resource "aws_lakeformation_resource" "support_bucket" {
  arn = "${data.aws_ssm_parameter.support_bucket_arn.value}"
  role_arn = "${data.aws_ssm_parameter.lakeformation_role_arn.value}"
}
resource "aws_lakeformation_resource" "raw_bucket" {
  arn = "${data.aws_ssm_parameter.raw_bucket_arn.value}"
  role_arn = "${data.aws_ssm_parameter.lakeformation_role_arn.value}"
}
resource "aws_lakeformation_resource" "cleaned_bucket" {
  arn = "${data.aws_ssm_parameter.cleaned_bucket_arn.value}"
  role_arn = "${data.aws_ssm_parameter.lakeformation_role_arn.value}"
}
resource "aws_lakeformation_resource" "curated_bucket" {
  arn = "${data.aws_ssm_parameter.curated_bucket_arn.value}"
  role_arn = "${data.aws_ssm_parameter.lakeformation_role_arn.value}"
}