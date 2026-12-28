################################################################################
# S3 BUCKET
################################################################################

resource "aws_s3_bucket" "s3_bucket" {
  bucket = "${var.project_name}-${var.bucket_prefix}-${var.aws_region}-${var.account_id}-${terraform.workspace}"

  tags = {
    "Resource" = "aws_s3_bucket"
    "Name"     = "${var.project_name}-${var.bucket_prefix}-${var.aws_region}-${var.account_id}-${terraform.workspace}"
  }
}

################################################################################
# CONTROLE DE POSSE E ACL
################################################################################

resource "aws_s3_bucket_ownership_controls" "s3_bucket_acl_enable" {
  count  = var.bucket_acl != null && var.bucket_acl != "" ? 1 : 0
  bucket = aws_s3_bucket.s3_bucket.id

  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_acl" "s3_bucket_acl" {
  count  = var.bucket_acl != null && var.bucket_acl != "" ? 1 : 0
  bucket = aws_s3_bucket.s3_bucket.id
  acl    = var.bucket_acl

  depends_on = [
    aws_s3_bucket_ownership_controls.s3_bucket_acl_enable
  ]
}

resource "aws_s3_bucket_ownership_controls" "s3_bucket_acl_disabled" {
  count  = var.bucket_acl == null || var.bucket_acl == "" ? 1 : 0
  bucket = aws_s3_bucket.s3_bucket.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }

  depends_on = [
    aws_s3_bucket_acl.s3_bucket_acl
  ]
}

################################################################################
# SEGURANÇA: CRIPTOGRAFIA (COM BUCKET KEY FINOPS) E BLOQUEIO PÚBLICO
################################################################################

resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_server_side_encryption" {
  bucket = aws_s3_bucket.s3_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = var.kms_key_arn != null && var.kms_key_arn != "" ? "aws:kms" : "AES256"
      kms_master_key_id = var.kms_key_arn != null && var.kms_key_arn != "" ? var.kms_key_arn : null
    }
    bucket_key_enabled = var.kms_key_arn != null && var.kms_key_arn != "" ? true : false
  }
}

resource "aws_s3_bucket_public_access_block" "s3_bucket_public_access_block" {
  bucket = aws_s3_bucket.s3_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

################################################################################
# VERSIONAMENTO, LOGS DE AUDITORIA E LIMPEZA FINOPS
################################################################################

resource "aws_s3_bucket_versioning" "s3_bucket_versioning_config" {
  bucket = aws_s3_bucket.s3_bucket.id

  versioning_configuration {
    status = var.enable_versioning
  }
}

resource "aws_s3_bucket_logging" "s3_bucket_logging_config" {
  count         = var.enable_logging != null && var.enable_logging != "" ? 1 : 0
  bucket        = aws_s3_bucket.s3_bucket.id
  target_bucket = var.enable_logging
  target_prefix = "${aws_s3_bucket.s3_bucket.id}/"

  target_object_key_format {
    partitioned_prefix {
      partition_date_source = "DeliveryTime"
    }
  }
}

# FinOps: remove automaticamente pedaços órfãos de envios que falharam pela metade
resource "aws_s3_bucket_lifecycle_configuration" "s3_bucket_lifecycle_multipart" {
  bucket = aws_s3_bucket.s3_bucket.id

  rule {
    id     = "limpar-uploads-incompletos"
    status = "Enabled"

    filter {}

    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}

################################################################################
# POLÍTICA PERSONALIZADA E EVENTBRIDGE (OPCIONAIS)
################################################################################

resource "aws_s3_bucket_policy" "s3_bucket_policy" {
  count  = var.bucket_policy != null && var.bucket_policy != "" ? 1 : 0
  bucket = aws_s3_bucket.s3_bucket.id
  policy = var.bucket_policy
}

resource "aws_s3_bucket_notification" "bucket_notification" {
  count       = var.events_eventbridge ? 1 : 0
  bucket      = aws_s3_bucket.s3_bucket.id
  eventbridge = true
}