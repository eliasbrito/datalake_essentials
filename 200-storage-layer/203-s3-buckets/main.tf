locals {
  export_attributes = ["arn", "name"]
  support_enable_logging  = var.support_enable_logging  == "Enabled" ? "${data.aws_ssm_parameter.logging_bucket_name.value}" : ""
  landing_enable_logging  = var.landing_enable_logging  == "Enabled" ? "${data.aws_ssm_parameter.logging_bucket_name.value}" : ""
  raw_enable_logging      = var.raw_enable_logging      == "Enabled" ? "${data.aws_ssm_parameter.logging_bucket_name.value}" : ""
  standard_enable_logging = var.standard_enable_logging == "Enabled" ? "${data.aws_ssm_parameter.logging_bucket_name.value}" : ""
  consumer_enable_logging = var.consumer_enable_logging == "Enabled" ? "${data.aws_ssm_parameter.logging_bucket_name.value}" : ""

  support_bucket_acl   = var.support_bucket_acl   != null ? var.support_bucket_acl : null
  landing_bucket_acl   = var.landing_bucket_acl   != null ? var.landing_bucket_acl : null
  raw_bucket_acl       = var.raw_bucket_acl       != null ? var.raw_bucket_acl : null
  standard_bucket_acl  = var.standard_bucket_acl  != null ? var.standard_bucket_acl : null
  consumer_bucket_acl  = var.consumer_bucket_acl  != null ? var.consumer_bucket_acl : null

  support_bucket_policy   = var.support_bucket_policy_path   != null ? templatefile(var.support_bucket_policy_path, {}) : null
  landing_bucket_policy   = var.landing_bucket_policy_path   != null ? templatefile(var.landing_bucket_policy_path, {}) : null
  raw_bucket_policy       = var.raw_bucket_policy_path       != null ? templatefile(var.raw_bucket_policy_path, {}) : null
  standard_bucket_policy  = var.standard_bucket_policy_path  != null ? templatefile(var.standard_bucket_policy_path, {}) : null
  consumer_bucket_policy  = var.consumer_bucket_policy_path  != null ? templatefile(var.consumer_bucket_policy_path, {}) : null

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
# SUPPORT BUCKET
module "support_s3_bucket" {
  source            = "../../modules/s3-buckets"

  aws_region        = "${var.aws_region}"
  account_id        = "${data.aws_caller_identity.current.account_id}"
  bucket_prefix     = "${var.support_bucket_prefix}"
  enable_versioning = "${var.support_enable_versioning}"
  enable_logging    = local.support_enable_logging
  bucket_acl        = local.support_bucket_acl
}

# LANDING BUCKET
module "landing_s3_bucket" {
  source                = "../../modules/s3-buckets"

  aws_region            = "${var.aws_region}"
  account_id            = "${data.aws_caller_identity.current.account_id}"
  bucket_prefix         = "${var.landing_bucket_prefix}"
  enable_versioning     = "${var.landing_enable_versioning}"
  enable_logging        = local.landing_enable_logging
  bucket_acl            = local.landing_bucket_acl
  bucket_policy         = local.landing_bucket_policy
}

# RAW BUCKET
module "raw_s3_bucket" {
  source            = "../../modules/s3-buckets"

  aws_region        = "${var.aws_region}"
  account_id        = "${data.aws_caller_identity.current.account_id}"
  bucket_prefix     = "${var.raw_bucket_prefix}"
  enable_versioning = "${var.raw_enable_versioning}"
  enable_logging    = local.raw_enable_logging
  bucket_acl        = local.raw_bucket_acl
}

# STANDARD BUCKET
module "standard_s3_bucket" {
  source            = "../../modules/s3-buckets"

  aws_region        = "${var.aws_region}"
  account_id        = "${data.aws_caller_identity.current.account_id}"
  bucket_prefix     = "${var.standard_bucket_prefix}"
  enable_versioning = "${var.standard_enable_versioning}"
  enable_logging    = local.standard_enable_logging
  bucket_acl        = local.standard_bucket_acl
}

# CONSUMER BUCKET
module "consumer_s3_bucket" {
  source            = "../../modules/s3-buckets"

  aws_region        = "${var.aws_region}"
  account_id        = "${data.aws_caller_identity.current.account_id}"
  bucket_prefix     = "${var.consumer_bucket_prefix}"
  enable_versioning = "${var.consumer_enable_versioning}"
  enable_logging    = local.consumer_enable_logging
  bucket_acl        = local.consumer_bucket_acl
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
# SUPPORT BUCKET
resource "aws_ssm_parameter" "ssm_param_support_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/${var.support_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? module.support_s3_bucket.bucket_arn : module.support_s3_bucket.bucket_id
}
# LANDING BUCKET
resource "aws_ssm_parameter" "ssm_param_landing_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/${var.landing_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? module.landing_s3_bucket.bucket_arn : module.landing_s3_bucket.bucket_id
}
# RAW BUCKET
resource "aws_ssm_parameter" "ssm_param_raw_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/${var.raw_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? module.raw_s3_bucket.bucket_arn : module.raw_s3_bucket.bucket_id
}
# STANDARD BUCKET
resource "aws_ssm_parameter" "ssm_param_standard_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/${var.standard_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? module.standard_s3_bucket.bucket_arn : module.standard_s3_bucket.bucket_id
}
# CONSUMER BUCKET
resource "aws_ssm_parameter" "ssm_param_consumer_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/${var.consumer_bucket_prefix}-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? module.consumer_s3_bucket.bucket_arn : module.consumer_s3_bucket.bucket_id
}