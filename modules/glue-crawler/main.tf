data "aws_caller_identity" "current" {}

################################################################################
# DATABASES
################################################################################
resource "aws_glue_catalog_database" "database" {
  name = "${var.crawler_database_name}_${terraform.workspace}"
}

################################################################################
# CRAWLER
################################################################################
resource "aws_glue_crawler" "crawler" {
  name                   = "${var.crawler_name}_${terraform.workspace}"
  database_name          = aws_glue_catalog_database.database.name
  role                   = var.crawler_role
  table_prefix           = var.crawler_table_prefix
  
  security_configuration = var.security_configuration_name

  dynamic "s3_target" {
    for_each = var.crawler_targets
    
    content {
      path = "s3://${var.bucket_name}/${s3_target.value}"
    }
  }
}