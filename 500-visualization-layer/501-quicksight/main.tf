################################################################################
# DATA INPUT CONFIGURATION
################################################################################

data "aws_caller_identity" "current" {}

################################################################################
# MODULE - QUICKSIGHT
################################################################################

module "quicksight" {
  source                   = "../../modules/quicksight"  
  
  account_id               = data.aws_caller_identity.current.account_id
  athena_output            = var.athena_output  
  athena_workgroup_name    = var.athena_workgroup_name 
  group_prefix             = var.group_prefix 
  member_name              = var.member_name 
  table_schema_dataset     = var.table_schema_dataset
  athena_table             = var.athena_table
}