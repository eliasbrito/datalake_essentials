locals {
  export_attributes = ["arn", "name"]
}

################################################################################
# REGISTERING S3 BUCKETS TO LAKEFORMATION
################################################################################

resource "aws_lakeformation_resource" "support_bucket" {
  arn      = data.aws_ssm_parameter.support_bucket_arn.value
  role_arn = aws_iam_role.lakeformation_role.arn
}
resource "aws_lakeformation_resource" "raw_bucket" {
  arn      = data.aws_ssm_parameter.raw_bucket_arn.value
  role_arn = aws_iam_role.lakeformation_role.arn
}
resource "aws_lakeformation_resource" "cleaned_bucket" {
  arn      = data.aws_ssm_parameter.cleaned_bucket_arn.value
  role_arn = aws_iam_role.lakeformation_role.arn
}
resource "aws_lakeformation_resource" "curated_bucket" {
  arn      = data.aws_ssm_parameter.curated_bucket_arn.value
  role_arn = aws_iam_role.lakeformation_role.arn
}

################################################################################
# ALLOWING SERVICES TO ACCESS S3 BUCKETS
################################################################################

resource "aws_lakeformation_permissions" "crawler_cleaned_bucket" {
  principal   = data.aws_ssm_parameter.cleaned_crawler_role_arn.value
  permissions = ["DATA_LOCATION_ACCESS"]
  data_location { arn = aws_lakeformation_resource.cleaned_bucket.arn }
}

resource "aws_lakeformation_permissions" "crawler_curated_bucket" {
  principal   = data.aws_ssm_parameter.curated_crawler_role_arn.value
  permissions = ["DATA_LOCATION_ACCESS"]
  data_location { arn = aws_lakeformation_resource.curated_bucket.arn }
}

resource "aws_lakeformation_permissions" "job_raw_to_cleaned_raw_bucket" {
  principal   = data.aws_ssm_parameter.job_raw_to_cleaned_role_arn.value
  permissions = ["DATA_LOCATION_ACCESS"]
  data_location { arn = aws_lakeformation_resource.raw_bucket.arn }
}

resource "aws_lakeformation_permissions" "job_raw_to_cleaned_cleaned_bucket" {
  principal   = data.aws_ssm_parameter.job_raw_to_cleaned_role_arn.value
  permissions = ["DATA_LOCATION_ACCESS"]
  data_location { arn = aws_lakeformation_resource.cleaned_bucket.arn }
}

resource "aws_lakeformation_permissions" "job_cleaned_to_curated_cleaned_bucket" {
  principal   = data.aws_ssm_parameter.job_cleaned_to_curated_role_arn.value
  permissions = ["DATA_LOCATION_ACCESS"]
  data_location { arn = aws_lakeformation_resource.cleaned_bucket.arn }
}

resource "aws_lakeformation_permissions" "job_cleaned_to_curated_curated_bucket" {
  principal   = data.aws_ssm_parameter.job_cleaned_to_curated_role_arn.value
  permissions = ["DATA_LOCATION_ACCESS"]
  data_location { arn = aws_lakeformation_resource.curated_bucket.arn }
}

resource "aws_lakeformation_permissions" "quicksight_curated_bucket" {
  principal   = data.aws_ssm_parameter.quicksight_role_arn.value
  permissions = ["DATA_LOCATION_ACCESS"]
  data_location { arn = aws_lakeformation_resource.curated_bucket.arn }
}

resource "aws_lakeformation_permissions" "quicksight_support_bucket" {
  principal   = data.aws_ssm_parameter.quicksight_role_arn.value
  permissions = ["DATA_LOCATION_ACCESS"]
  data_location { arn = aws_lakeformation_resource.support_bucket.arn }
}

################################################################################
# ALLOWING SERVICES TO ACCESS GLUE CATALOG
################################################################################

resource "aws_lakeformation_permissions" "crawler_cleaned_database" {
  principal   = data.aws_ssm_parameter.cleaned_crawler_role_arn.value
  permissions = ["ALL"]
  database { name = data.aws_ssm_parameter.cleaned_database_name.value }
}

resource "aws_lakeformation_permissions" "crawler_cleaned_table" {
  principal   = data.aws_ssm_parameter.cleaned_crawler_role_arn.value
  permissions = ["ALL"]
  table {
    database_name = data.aws_ssm_parameter.cleaned_database_name.value
    wildcard      = true
  }
}

resource "aws_lakeformation_permissions" "crawler_curated_database" {
  principal   = data.aws_ssm_parameter.curated_crawler_role_arn.value
  permissions = ["ALL"]
  database { name = data.aws_ssm_parameter.curated_database_name.value }
}

resource "aws_lakeformation_permissions" "crawler_curated_table" {
  principal   = data.aws_ssm_parameter.curated_crawler_role_arn.value
  permissions = ["ALL"]
  table {
    database_name = data.aws_ssm_parameter.curated_database_name.value
    wildcard      = true
  }
}

resource "aws_lakeformation_permissions" "quicksight_curated_database" {
  principal   = "IAM_ALLOWED_PRINCIPALS"
  permissions = ["ALL"]
  database { name = data.aws_ssm_parameter.curated_database_name.value }
}

resource "aws_lakeformation_permissions" "quicksight_curated_table" {
  principal   = data.aws_ssm_parameter.quicksight_role_arn.value
  permissions = ["ALL"]
  table {
    database_name = data.aws_ssm_parameter.curated_database_name.value
    wildcard      = true
  }
}

resource "aws_lakeformation_permissions" "allowed_principals_processed_table" {
  principal   = "IAM_ALLOWED_PRINCIPALS"
  permissions = ["ALL"]
  table {
    database_name = data.aws_ssm_parameter.cleaned_database_name.value
    name          = "processed"
  }
}

################################################################################
# FOR_EACH TRICK 
################################################################################
resource "aws_lakeformation_permissions" "allowed_principals_queries" {
  for_each    = toset(var.query_tables)
  
  principal   = "IAM_ALLOWED_PRINCIPALS"
  permissions = ["ALL"]

  table {
    database_name = data.aws_ssm_parameter.curated_database_name.value
    name          = each.value
  }
}