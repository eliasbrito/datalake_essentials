locals {
  export_attributes = ["arn", "name"]
}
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
# # REGISTERING S3 BUCKETS TO LAKEFORMATION
# ######################################################################################################################
resource "aws_lakeformation_resource" "support_bucket" {
  arn = "${data.aws_ssm_parameter.support_bucket_arn.value}"
  role_arn = "${data.aws_ssm_parameter.lakeformation_role_arn.value}"
}
resource "aws_lakeformation_resource" "raw_bucket" {
  arn = "${data.aws_ssm_parameter.raw_bucket_arn.value}"
  role_arn = "${data.aws_ssm_parameter.lakeformation_role_arn.value}"
}
resource "aws_lakeformation_resource" "cleaned_bucket" {
  arn = "${data.aws_ssm_parameter.cleaned_bucket_arn.value}"
  role_arn = "${data.aws_ssm_parameter.lakeformation_role_arn.value}"
}
resource "aws_lakeformation_resource" "curated_bucket" {
  arn = "${data.aws_ssm_parameter.curated_bucket_arn.value}"
  role_arn = "${data.aws_ssm_parameter.lakeformation_role_arn.value}"
}
# ######################################################################################################################
# # ALLOWING THE SERVICES TO ACCESS S3 BUCKETS
# ######################################################################################################################
resource "aws_lakeformation_permissions" "crawler_cleaned_bucket" {
  principal   = "${data.aws_ssm_parameter.cleaned_crawler_role_arn.value}"
  permissions = ["DATA_LOCATION_ACCESS"]

  data_location {
    arn = aws_lakeformation_resource.cleaned_bucket.arn
  }
}

resource "aws_lakeformation_permissions" "crawler_curated_bucket" {
  principal   = "${data.aws_ssm_parameter.curated_crawler_role_arn.value}"
  permissions = ["DATA_LOCATION_ACCESS"]

  data_location {
    arn = aws_lakeformation_resource.curated_bucket.arn
  }
}

resource "aws_lakeformation_permissions" "job_raw_to_cleaned_raw_bucket" {
  principal   = "${data.aws_ssm_parameter.job_raw_to_cleaned_role_arn.value}"
  permissions = ["DATA_LOCATION_ACCESS"]

  data_location {
    arn = aws_lakeformation_resource.raw_bucket.arn
  }
}

resource "aws_lakeformation_permissions" "job_raw_to_cleaned_cleaned_bucket" {
  principal   = "${data.aws_ssm_parameter.job_raw_to_cleaned_role_arn.value}"
  permissions = ["DATA_LOCATION_ACCESS"]

  data_location {
    arn = aws_lakeformation_resource.cleaned_bucket.arn
  }
}

resource "aws_lakeformation_permissions" "job_cleaned_to_curated_cleaned_bucket" {
  principal   = "${data.aws_ssm_parameter.job_cleaned_to_curated_role_arn.value}"
  permissions = ["DATA_LOCATION_ACCESS"]

  data_location {
    arn = aws_lakeformation_resource.cleaned_bucket.arn
  }
}

resource "aws_lakeformation_permissions" "job_cleaned_to_curated_curated_bucket" {
  principal   = "${data.aws_ssm_parameter.job_cleaned_to_curated_role_arn.value}"
  permissions = ["DATA_LOCATION_ACCESS"]

  data_location {
    arn = aws_lakeformation_resource.curated_bucket.arn
  }
}

resource "aws_lakeformation_permissions" "quicksight_curated_bucket" {
  principal   = "${data.aws_ssm_parameter.quicksight_role_arn.value}"
  permissions = ["DATA_LOCATION_ACCESS"]

  data_location {
    arn = aws_lakeformation_resource.curated_bucket.arn
  }
}
# ######################################################################################################################
# # ALLOWING THE SERVICES TO ACCESS GLUE CATALOG DATABASES AND/OR TABLES
# ######################################################################################################################
resource "aws_lakeformation_permissions" "crawler_cleaned_table" {
  principal   = "${data.aws_ssm_parameter.cleaned_crawler_role_arn.value}"
  permissions = ["SELECT", "INSERT", "DESCRIBE"]

  table {
    database_name = "${data.aws_ssm_parameter.cleaned_database_name.value}"
    name = "${data.aws_ssm_parameter.cleaned_table_name.value}"
  }
}

resource "aws_lakeformation_permissions" "crawler_curated_table" {
  principal   = "${data.aws_ssm_parameter.curated_crawler_role_arn.value}"
  permissions = ["SELECT", "INSERT", "DESCRIBE"]

  table {
    database_name = "${data.aws_ssm_parameter.curated_database_name.value}"
    name = "${data.aws_ssm_parameter.curated_table_name.value}"
  }
}

resource "aws_lakeformation_permissions" "quicksight_curated_table" {
  principal   = "${data.aws_ssm_parameter.quicksight_role_arn.value}"
  permissions = ["SELECT", "INSERT", "DESCRIBE"]

  table {
    database_name = "${data.aws_ssm_parameter.curated_database_name.value}"
    name = "${data.aws_ssm_parameter.curated_table_name.value}"
  }
}