######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_ssm_parameter" "cleaned_bucket_arn" {
  name            = "/${module.workspace.environment}/cleaned-bucket/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "cleaned_bucket_name" {
  name            = "/${module.workspace.environment}/cleaned-bucket/name"
  with_decryption = true
}

data "aws_ssm_parameter" "curated_bucket_arn" {
  name            = "/${module.workspace.environment}/curated-bucket/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "curated_bucket_name" {
  name            = "/${module.workspace.environment}/curated-bucket/name"
  with_decryption = true
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################

# CLEANED
resource "aws_glue_catalog_database" "database_cleaned" {
  name = "${var.cleaned_crawler_database_name}_${module.workspace.environment}"
}
resource "aws_glue_crawler" "crawler_cleaned" {
  database_name = "${aws_glue_catalog_database.database_cleaned.name}"
  name          = "${var.cleaned_crawler_name}_${module.workspace.environment}"
  role          = "${aws_iam_role.cleaned_crawler_role.name}"
  table_prefix  = "${var.cleaned_crawler_table_prefix}"

  dynamic "s3_target" {
     for_each = "${var.cleaned_crawler_targets}"
    content {
      path = "s3://${data.aws_ssm_parameter.cleaned_bucket_name.value}/${s3_target.value}"
    }
  }
}

# CURATED
resource "aws_glue_catalog_database" "database_curated" {
  name = "${var.curated_crawler_database_name}_${module.workspace.environment}"
}
resource "aws_glue_crawler" "crawler_curated" {
  database_name = "${aws_glue_catalog_database.database_curated.name}"
  name          = "${var.curated_crawler_name}_${module.workspace.environment}"
  role          = "${aws_iam_role.curated_crawler_role.name}"
  table_prefix  = "${var.curated_crawler_table_prefix}"

  dynamic "s3_target" {
     for_each = "${var.curated_crawler_targets}"
    content {
      path = "s3://${data.aws_ssm_parameter.curated_bucket_name.value}/${s3_target.value}"
    }
  }
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "cleaned_crawler_arn" {
  name  = "/${module.workspace.environment}/cleaned-crawler/arn"
  type  = "String"
  value = "${aws_glue_crawler.crawler_cleaned.arn}"
}

resource "aws_ssm_parameter" "cleaned_crawler_name" {
  name  = "/${module.workspace.environment}/cleaned-crawler/name"
  type  = "String"
  value = "${aws_glue_crawler.crawler_cleaned.name}"
}

resource "aws_ssm_parameter" "cleaned_database_name" {
  name  = "/${module.workspace.environment}/cleaned-database/name"
  type  = "String"
  value = "${aws_glue_catalog_database.database_cleaned.name}"
}

resource "aws_ssm_parameter" "cleaned_crawler_role_arn" {
  name  = "/${module.workspace.environment}/cleaned-crawler-role/arn"
  type  = "String"
  value = "${aws_iam_role.cleaned_crawler_role.arn}"
}

resource "aws_ssm_parameter" "curated_crawler_arn" {
  name  = "/${module.workspace.environment}/curated-crawler/arn"
  type  = "String"
  value = "${aws_glue_crawler.crawler_curated.arn}"
}

resource "aws_ssm_parameter" "curated_crawler_name" {
  name  = "/${module.workspace.environment}/curated-crawler/name"
  type  = "String"
  value = "${aws_glue_crawler.crawler_curated.name}"
}

resource "aws_ssm_parameter" "curated_database_name" {
  name  = "/${module.workspace.environment}/curated-database/name"
  type  = "String"
  value = "${aws_glue_catalog_database.database_curated.name}"
}

resource "aws_ssm_parameter" "curated_crawler_role_arn" {
  name  = "/${module.workspace.environment}/curated-crawler-role/arn"
  type  = "String"
  value = "${aws_iam_role.curated_crawler_role.arn}"
}