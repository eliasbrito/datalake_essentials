################################################################################
# DATA INPUT CONFIGURATION (Parameter Store)
################################################################################

data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "curated_database_name" {
  name = "/${terraform.workspace}/curated-database/name"
}

data "aws_ssm_parameter" "curated_bucket_arn" {
  name = "/${terraform.workspace}/curated-bucket/arn"
}

data "aws_ssm_parameter" "support_bucket_arn" {
  name = "/${terraform.workspace}/support-bucket/arn"
}

data "aws_ssm_parameter" "support_bucket_name" {
  name = "/${terraform.workspace}/support-bucket/name"
}

################################################################################
# MODULE - QUICKSIGHT 
################################################################################

module "quicksight" {
  source = "../../modules/quicksight"

  project_name          = var.project_name
  aws_region            = var.aws_region
  account_id            = data.aws_caller_identity.current.account_id
  kms_key_arn           = data.aws_ssm_parameter.kms_key_arn.value
  curated_database_name = data.aws_ssm_parameter.curated_database_name.value
  curated_bucket_arn    = data.aws_ssm_parameter.curated_bucket_arn.value
  support_bucket_arn    = data.aws_ssm_parameter.support_bucket_arn.value
  support_bucket_name   = data.aws_ssm_parameter.support_bucket_name.value

  aws_data_catalog       = var.aws_data_catalog
  athena_output          = var.athena_output
  athena_workgroup_name  = var.athena_workgroup_name
  group_prefix           = var.group_prefix
  member_name            = var.member_name
  table_schema_dataset   = var.table_schema_dataset
  athena_table           = var.athena_table
  permissions_datasource = var.permissions_datasource
  permissions_dataset    = var.permissions_dataset
}

################################################################################
# PARAMETER STORE OUTPUTS 
################################################################################

resource "aws_ssm_parameter" "quicksight_role_arn" {
  name      = "/${terraform.workspace}/quicksight-role/arn"
  type      = "String"
  overwrite = true
  value     = module.quicksight.quicksight_role_arn
}

resource "aws_ssm_parameter" "athena_workgroup_name" {
  name      = "/${terraform.workspace}/athena-workgroup/name"
  type      = "String"
  overwrite = true
  value     = module.quicksight.athena_workgroup_name
}