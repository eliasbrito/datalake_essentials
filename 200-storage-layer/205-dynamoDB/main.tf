# ######################################################################################################################
# # 
# ######################################################################################################################
module "dynamodb" {
  source                                  = "../../modules/dynamodb"
  dynamodb_table_name                     = "${var.dynamodb_table_name}"
  dynamodb_table_billing_mode             = "${var.dynamodb_table_billing_mode}"
  dynamodb_table_hash_key                 = "${var.dynamodb_table_hash_key}"
  dynamodb_table_range_key                = "${var.dynamodb_table_range_key}"
  dynamodb_table_hash_key_attribute_type  = "${var.dynamodb_table_hash_key_attribute_type}"
  dynamodb_table_range_key_attribute_type = "${var.dynamodb_table_range_key_attribute_type}"
}