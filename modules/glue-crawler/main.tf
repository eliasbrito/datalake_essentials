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
resource "aws_glue_catalog_database" "database" {
  name = "${var.crawler_database_name}_${module.workspace.environment}"
}

# ######################################################################################################################
# # CRAWLER
# ######################################################################################################################
resource "aws_glue_crawler" "crawler" {
  database_name = "${aws_glue_catalog_database.database.name}"
  name          = "${var.crawler_name}_${module.workspace.environment}"
  role          = "${var.crawler_role}"
  table_prefix  = "${var.crawler_table_prefix}"

  dynamic "s3_target" {
     for_each = "${var.crawler_targets}"
    content {
      path = "s3://${var.bucket_name}/${s3_target.value}"
    }
  }
}