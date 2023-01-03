# ######################################################################################################################
# # Module - Logging, Support, Raw, Cleaned and Curated Bucket
# ######################################################################################################################
module "s3_buckets" {
  source                   = "../../modules/s3Buckets"
  # BUCKET NAME
  aws_region                = "${var.aws_region}"
  logging_bucket_prefix     = "${var.logging_bucket_prefix}"
  support_bucket_prefix     = "${var.support_bucket_prefix}"
  raw_bucket_prefix         = "${var.raw_bucket_prefix}"
  cleaned_bucket_prefix     = "${var.cleaned_bucket_prefix}"
  curated_bucket_prefix     = "${var.curated_bucket_prefix}"
  #VERSIONING
  support_enable_versioning = "${var.support_enable_versioning}"
  raw_enable_versioning     = "${var.raw_enable_versioning}"
  cleaned_enable_versioning = "${var.cleaned_enable_versioning}"
  curated_enable_versioning = "${var.curated_enable_versioning}"
}