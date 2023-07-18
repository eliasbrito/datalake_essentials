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

# ######################################################################################################################
# # THE ACCESS LOGGING BUCKET
# ######################################################################################################################
resource "aws_s3_bucket" "s3_bucket_server_access_logs" {
  bucket = "${module.workspace.organization}-${var.logging_bucket_prefix}-${var.aws_region}-${var.account_id}-${module.workspace.environment}"

  tags = {
    "Resource" = "aws_s3_bucket",
    "Name"     = "${module.workspace.organization}-${var.logging_bucket_prefix}-${var.aws_region}-${var.account_id}-${module.workspace.environment}"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_server_access_logs_server_side_encryption" {
  bucket = aws_s3_bucket.s3_bucket_server_access_logs.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "s3_bucket_server_access_logs_public_access_block" {
  bucket = aws_s3_bucket.s3_bucket_server_access_logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "s3_bucket_acl_disabled" {
  bucket = aws_s3_bucket.s3_bucket_server_access_logs.id
  rule {
    object_ownership = "ObjectWriter"
  }
}
resource "aws_s3_bucket_acl" "s3_bucket_server_access_logs_acl" {
  bucket = aws_s3_bucket.s3_bucket_server_access_logs.id
  acl    = "log-delivery-write"
  depends_on = [
    aws_s3_bucket_ownership_controls.s3_bucket_acl_disabled
  ]
}

data "aws_iam_policy_document" "inline_policy" {
  statement {
    actions = [
      "s3:PutObject",
      "s3:GetBucketAcl",
    ]
    principals {
      type        = "Service"
      identifiers = ["s3.amazonaws.com", "redshift.amazonaws.com"]
    }
    resources = [
      aws_s3_bucket.s3_bucket_server_access_logs.arn,
      "${aws_s3_bucket.s3_bucket_server_access_logs.arn}/*"
    ]
  }
}
resource "aws_s3_bucket_policy" "s3_bucket_server_access_logs" {
  bucket = aws_s3_bucket.s3_bucket_server_access_logs.id
  policy = data.aws_iam_policy_document.inline_policy.json
}