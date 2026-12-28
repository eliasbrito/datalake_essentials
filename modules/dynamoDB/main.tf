#------------------------------------------------------------------------------
# DynamoDB Table 
#------------------------------------------------------------------------------
resource "aws_dynamodb_table" "approvals_table" {
  name         = "${var.project_name}-${var.dynamodb_table_name}-${terraform.workspace}"
  billing_mode = var.dynamodb_table_billing_mode
  hash_key     = var.dynamodb_table_hash_key
  range_key    = var.dynamodb_table_range_key != "" ? var.dynamodb_table_range_key : null

  attribute {
    name = var.dynamodb_table_hash_key
    type = var.dynamodb_table_hash_key_attribute_type
  }

  dynamic "attribute" {
    for_each = var.dynamodb_table_range_key != null && var.dynamodb_table_range_key != "" ? [1] : []

    content {
      name = var.dynamodb_table_range_key
      type = var.dynamodb_table_range_key_attribute_type
    }
  }

  point_in_time_recovery {
    enabled = true
  }

  server_side_encryption {
    enabled     = true
    kms_key_arn = var.kms_key_arn
  }
}