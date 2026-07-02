################################################################################
# DATA INPUT CONFIGURATION
################################################################################

data "aws_ssm_parameter" "kms_key_arn"{
    name = "/${terraform.workspace}/foundation/kms/arn"
}

################################################################################
# RESOURCE CONFIGURATION
################################################################################

module "dynamodb_approvals_table" {
  source = "../../modules/dynamodb"
  
  dynamodb_table_name     = var.dynamodb_table_name     
  dynamodb_table_hash_key = var.dynamodb_table_hash_key 
  
  kms_key_arn      = data.aws_ssm_parameter.kms_key_arn.value
}

################################################################################
# PARAMETER STORE OUTPUTS
################################################################################

resource "aws_ssm_parameter" "dynamodb_approvals_table_name" {
  name  = "/${terraform.workspace}/dynamodb_approvals_table/name"
  type  = "String"
  value = module.dynamodb_approvals_table.dynamodb_table_name
}