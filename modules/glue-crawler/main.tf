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
# # DATABASES
# ######################################################################################################################
resource "aws_glue_catalog_database" "consumer_database" {
  name = "${var.consumer_crawler_database}_${module.workspace.environment}"
}

# ######################################################################################################################
# # CONSUMER CRAWLER
# ######################################################################################################################
resource "aws_glue_crawler" "consumer_crawler" {
  database_name = aws_glue_catalog_database.consumer_database.name
  name          = "${var.consumer_crawler_name}_${module.workspace.environment}"
  role          = aws_iam_role.consumer_crawler_role.name
  table_prefix  = var.consumer_crawler_table_prefix

  dynamic "s3_target" {
     for_each = var.consumer_crawler_targets
    content {
      path = "s3://${var.consumer_bucket_name}/${s3_target.value}"
    }
  }
}
