# ######################################################################################################################
# # Module - Logging, Support, Raw, Cleaned and Curated Bucket
# ######################################################################################################################
module "s3_buckets" {
  source                   = "../../modules/s3Buckets"
  logging_bucket_prefix    = "${var.logging_bucket_prefix}"
  support_bucket_prefix    = "${var.support_bucket_prefix}"
  raw_bucket_prefix        = "${var.raw_bucket_prefix}"
  cleaned_bucket_prefix    = "${var.cleaned_bucket_prefix}"
  curated_bucket_prefix    = "${var.curated_bucket_prefix}"
}