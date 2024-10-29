#######################################################################################################################
# LOCALS
#######################################################################################################################
locals {
  export_attributes = ["arn", "name"]
  raw_enable_logging     = var.raw_enable_logging      == "Enabled" ? "${data.aws_ssm_parameter.logging_bucket_name.value}" : ""
  cleaned_enable_logging = var.cleaned_enable_logging  == "Enabled" ? "${data.aws_ssm_parameter.logging_bucket_name.value}" : ""
  curated_enable_logging = var.curated_enable_logging == "Enabled" ? "${data.aws_ssm_parameter.logging_bucket_name.value}" : ""
  support_enable_logging = var.support_enable_logging  == "Enabled" ? "${data.aws_ssm_parameter.logging_bucket_name.value}" : ""

  raw_bucket_acl     = var.raw_bucket_acl       != null ? var.raw_bucket_acl : null
  cleaned_bucket_acl = var.cleaned_bucket_acl   != null ? var.cleaned_bucket_acl : null
  curated_bucket_acl = var.curated_bucket_acl  != null ? var.curated_bucket_acl : null
  support_bucket_acl = var.support_bucket_acl   != null ? var.support_bucket_acl : null

  raw_bucket_policy     = var.raw_bucket_policy_path       != null ? templatefile(var.raw_bucket_policy_path, {}) : null
  cleaned_bucket_policy = var.cleaned_bucket_policy_path   != null ? templatefile(var.cleaned_bucket_policy_path, {}) : null
  curated_bucket_policy = var.curated_bucket_policy_path  != null ? templatefile(var.curated_bucket_policy_path, {}) : null
  support_bucket_policy = var.support_bucket_policy_path   != null ? templatefile(var.support_bucket_policy_path, {}) : null
}

######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "logging_bucket_name"{
  name = "/${module.workspace.environment}/logging-bucket/name"
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
# RAW BUCKET
module "raw_s3_bucket" {
  source             = "../../modules/s3-buckets"

  aws_region         = "${var.aws_region}"
  account_id         = "${data.aws_caller_identity.current.account_id}"
  bucket_prefix      = "${var.raw_bucket_prefix}"
  enable_versioning  = "${var.raw_enable_versioning}"
  enable_logging     = local.raw_enable_logging
  bucket_acl         = local.raw_bucket_acl
  bucket_policy      = local.raw_bucket_policy
  events_eventbridge = "${var.raw_bucket_events_eventbridge}"
}

# CLEANED BUCKET
module "cleaned_s3_bucket" {
  source                = "../../modules/s3-buckets"

  aws_region            = "${var.aws_region}"
  account_id            = "${data.aws_caller_identity.current.account_id}"
  bucket_prefix         = "${var.cleaned_bucket_prefix}"
  enable_versioning     = "${var.cleaned_enable_versioning}"
  enable_logging        = local.cleaned_enable_logging
  bucket_acl            = local.cleaned_bucket_acl
  bucket_policy         = local.cleaned_bucket_policy
  events_eventbridge    = "${var.cleaned_bucket_events_eventbridge}"
}

# CURATED BUCKET
module "curated_s3_bucket" {
  source             = "../../modules/s3-buckets"

  aws_region         = "${var.aws_region}"
  account_id         = "${data.aws_caller_identity.current.account_id}"
  bucket_prefix      = "${var.curated_bucket_prefix}"
  enable_versioning  = "${var.curated_enable_versioning}"
  enable_logging     = local.curated_enable_logging
  bucket_acl         = local.curated_bucket_acl
  bucket_policy      = local.curated_bucket_policy
  events_eventbridge = "${var.curated_bucket_events_eventbridge}"
}

# SUPPORT BUCKET
module "support_s3_bucket" {
  source             = "../../modules/s3-buckets"

  aws_region         = "${var.aws_region}"
  account_id         = "${data.aws_caller_identity.current.account_id}"
  bucket_prefix      = "${var.support_bucket_prefix}"
  enable_versioning  = "${var.support_enable_versioning}"
  enable_logging     = local.support_enable_logging
  bucket_acl         = local.support_bucket_acl
  bucket_policy      = local.support_bucket_policy
  events_eventbridge = "${var.support_bucket_events_eventbridge}"
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
# RAW BUCKET
resource "aws_ssm_parameter" "ssm_param_raw_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/${var.raw_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  value     = element(local.export_attributes, count.index) == "arn" ? module.raw_s3_bucket.bucket_arn : module.raw_s3_bucket.bucket_id
}

# CLEANED BUCKET
resource "aws_ssm_parameter" "ssm_param_cleaned_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/${var.cleaned_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  value     = element(local.export_attributes, count.index) == "arn" ? module.cleaned_s3_bucket.bucket_arn : module.cleaned_s3_bucket.bucket_id
}

# CURATED BUCKET
resource "aws_ssm_parameter" "ssm_param_curated_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/${var.curated_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  value     = element(local.export_attributes, count.index) == "arn" ? module.curated_s3_bucket.bucket_arn : module.curated_s3_bucket.bucket_id
}

# SUPPORT BUCKET
resource "aws_ssm_parameter" "ssm_param_support_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/${var.support_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  value     = element(local.export_attributes, count.index) == "arn" ? module.support_s3_bucket.bucket_arn : module.support_s3_bucket.bucket_id
}