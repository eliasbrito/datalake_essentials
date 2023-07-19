module "workspace" {
    source         = "../workspace"
    workspace_name = terraform.workspace
}

#------------------------------------------------------------------------------
# DynamoDB
#------------------------------------------------------------------------------

resource "aws_dynamodb_table" "approvals_table" {
  name         = "${module.workspace.organization}-${var.dynamodb_table_name}-${module.workspace.environment}"
  billing_mode = "${var.dynamodb_table_billing_mode}"
  hash_key     = "${var.dynamodb_table_hash_key}"
  range_key    = "${var.dynamodb_table_range_key}"
  
  attribute {
    name = "${var.dynamodb_table_hash_key}"
    type = "${var.dynamodb_table_hash_key_attribute_type}"
  }

  attribute {
    name = "${var.dynamodb_table_range_key}"
    type = "${var.dynamodb_table_range_key_attribute_type}"
  }

  point_in_time_recovery {
    enabled = true
  }

  server_side_encryption {
    enabled = true
  }
}