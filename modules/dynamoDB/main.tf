resource "aws_dynamodb_table" "processing_control" {
  name         = "${var.dynamodb_table_name}"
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

  server_side_encryption {
    enabled = true
  }

  point_in_time_recovery {
    enabled = true
  }
}