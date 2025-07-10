#######################################################################################################################
# THE MODULE BLOCK 
#######################################################################################################################
module "workspace" {
  source         = "../workspace"
  workspace_name = terraform.workspace
}

#######################################################################################################################
# S3 BUCKETS
#######################################################################################################################
resource "aws_s3_bucket" "s3_bucket" {
  bucket = "${module.workspace.organization}-${var.bucket_prefix}-${var.aws_region}-${var.account_id}-${module.workspace.environment}"

  tags = {
    "Resource" = "aws_s3_bucket",
    "Name"     = "${module.workspace.organization}-${var.bucket_prefix}-${var.aws_region}-${var.account_id}-${module.workspace.environment}"
  }
}

resource "aws_s3_bucket_ownership_controls" "s3_bucket_acl_enable" {
  count = var.bucket_acl != null ? 1 : 0

  bucket = aws_s3_bucket.s3_bucket.id
  rule {
    object_ownership = "ObjectWriter"
  }

}

resource "aws_s3_bucket_acl" "s3_bucket_acl" {
  count = var.bucket_acl != null ? 1 : 0

  bucket = aws_s3_bucket.s3_bucket.id
  acl    = var.bucket_acl
  depends_on = [
    aws_s3_bucket_ownership_controls.s3_bucket_acl_enable
  ]
}

resource "aws_s3_bucket_ownership_controls" "s3_bucket_acl_disabled" {
  count = var.bucket_acl == null ? 1 : 0

  bucket = aws_s3_bucket.s3_bucket.id
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
  depends_on = [aws_s3_bucket_acl.s3_bucket_acl]
}

resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_server_side_encryption" {
  bucket = aws_s3_bucket.s3_bucket.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "s3_bucket_public_access_block" {
  bucket = aws_s3_bucket.s3_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "s3_bucket_versioning_config" {
  bucket = aws_s3_bucket.s3_bucket.id
  versioning_configuration {
    status = var.enable_versioning
  }
}

resource "aws_s3_bucket_logging" "s3_bucket_logging_config" {
  count         = var.enable_logging != "" ? 1 : 0
  bucket        = aws_s3_bucket.s3_bucket.id
  target_bucket = var.enable_logging
  target_prefix = "${aws_s3_bucket.s3_bucket.id}/"
  target_object_key_format {
    partitioned_prefix {
      partition_date_source = "DeliveryTime"
    }
  }
}

resource "aws_s3_bucket_policy" "s3_bucket_policy" {
  count = var.bucket_policy != null ? 1 : 0

  bucket = aws_s3_bucket.s3_bucket.id
  policy = var.bucket_policy
}

resource "aws_s3_bucket_notification" "bucket_notification" {
  bucket      = aws_s3_bucket.s3_bucket.id
  eventbridge = var.events_eventbridge
}