<<<<<<< HEAD
################################################################################
# S3 BUCKETS
################################################################################
=======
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
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
resource "aws_s3_bucket" "s3_bucket" {
  bucket = "${var.project_name}-${var.bucket_prefix}-${var.aws_region}-${var.account_id}-${terraform.workspace}"

  tags = {
    "Resource" = "aws_s3_bucket"
    "Name"     = "${var.project_name}-${var.bucket_prefix}-${var.aws_region}-${var.account_id}-${terraform.workspace}"
  }
}

resource "aws_s3_bucket_ownership_controls" "s3_bucket_acl_enable" {
<<<<<<< HEAD
  count  = var.bucket_acl != null ? 1 : 0
=======
  count = var.bucket_acl != null ? 1 : 0

>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
  bucket = aws_s3_bucket.s3_bucket.id
  
  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_acl" "s3_bucket_acl" {
<<<<<<< HEAD
  count  = var.bucket_acl != null ? 1 : 0
=======
  count = var.bucket_acl != null ? 1 : 0

>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
  bucket = aws_s3_bucket.s3_bucket.id
  acl    = var.bucket_acl
  
  depends_on = [
    aws_s3_bucket_ownership_controls.s3_bucket_acl_enable
  ]
}

resource "aws_s3_bucket_ownership_controls" "s3_bucket_acl_disabled" {
<<<<<<< HEAD
  count  = var.bucket_acl == null ? 1 : 0
=======
  count = var.bucket_acl == null ? 1 : 0

>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
  bucket = aws_s3_bucket.s3_bucket.id
  
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
  
  depends_on = [aws_s3_bucket_acl.s3_bucket_acl]
}

# Se passar uma Chave KMS, ele usa KMS. Se não passar, ele vai para o AES256.
resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_server_side_encryption" {
  bucket = aws_s3_bucket.s3_bucket.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = var.kms_key_arn != null ? "aws:kms" : "AES256"
      kms_master_key_id = var.kms_key_arn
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
<<<<<<< HEAD
  count  = var.enable_logging != "" ? 1 : 0
  bucket = aws_s3_bucket.s3_bucket.id

=======
  count         = var.enable_logging != "" ? 1 : 0
  bucket        = aws_s3_bucket.s3_bucket.id
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
  target_bucket = var.enable_logging
  target_prefix = "${aws_s3_bucket.s3_bucket.id}/"
  target_object_key_format {
    partitioned_prefix {
      partition_date_source = "DeliveryTime"
    }
  }
}

resource "aws_s3_bucket_policy" "s3_bucket_policy" {
<<<<<<< HEAD
  count  = var.bucket_policy != "" ? 1 : 0
  bucket = aws_s3_bucket.s3_bucket.id
  policy = var.bucket_policy
=======
  count = var.bucket_policy != null ? 1 : 0

  bucket = aws_s3_bucket.s3_bucket.id
  policy = var.bucket_policy
}

resource "aws_s3_bucket_notification" "bucket_notification" {
  bucket      = aws_s3_bucket.s3_bucket.id
  eventbridge = var.events_eventbridge
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
}