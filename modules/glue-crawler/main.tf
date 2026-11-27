################################################################################
# DATABASES
################################################################################
resource "aws_glue_catalog_database" "database" {
  name        = "${var.crawler_database_name}_${terraform.workspace}"
  description = "Catálogo de dados ${var.crawler_database_name} do projeto ${var.project_name} - ambiente ${terraform.workspace}"
}

################################################################################
# CRAWLER
################################################################################
resource "aws_glue_crawler" "crawler" {
  name                   = "${var.project_name}-${var.crawler_name}-${terraform.workspace}"
  database_name          = aws_glue_catalog_database.database.name
  role                   = var.crawler_role
  table_prefix           = var.crawler_table_prefix
  schedule               = var.schedule
  security_configuration = var.security_configuration_name

  dynamic "s3_target" {
    for_each = var.crawler_targets

    content {
      path = "s3://${var.bucket_name}/${trimprefix(s3_target.value, "/")}"
    }
  }

  schema_change_policy {
    delete_behavior = "LOG"
    update_behavior = "UPDATE_IN_DATABASE"
  }
}