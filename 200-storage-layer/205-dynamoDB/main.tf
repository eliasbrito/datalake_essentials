######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################

module "dynamodb_approvals_table" {
  source = "../../modules/dynamodb"
  dynamodb_table_name     = "${var.dynamodb_table_name}"
  dynamodb_table_hash_key = "${var.dynamodb_table_hash_key}"
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################

resource "aws_ssm_parameter" "dynamodb_approvals_table_name" {
  name  = "/${module.workspace.environment}/dynamodb_approvals_table/name"
  type  = "String"
  value = module.dynamodb_approvals_table.dynamodb_table_name
}