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
# # THE ACCESS LOGGING BUCKET
# ######################################################################################################################
resource "aws_s3_bucket" "s3_bucket_server_access_logs" {
  bucket = "${module.workspace.organization}-${var.logging_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"

  tags = {
    "Resource" = "aws_s3_bucket",
    "Name"     = "${module.workspace.organization}-${var.logging_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"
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

resource "aws_s3_bucket_acl" "s3_bucket_server_access_logs_acl" {
  bucket = aws_s3_bucket.s3_bucket_server_access_logs.id
  acl    = "log-delivery-write"
}

resource "aws_ssm_parameter" "ssm_param_logging_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/logger-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? aws_s3_bucket.s3_bucket_server_access_logs.arn : aws_s3_bucket.s3_bucket_server_access_logs.id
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

# ######################################################################################################################
# # SUPPORT BUCKET 
# ######################################################################################################################
resource "aws_s3_bucket" "s3_bucket_support" {
  bucket = "${module.workspace.organization}-${var.support_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"

  tags = {
    "Resource" = "aws_s3_bucket",
    "Name"     = "${module.workspace.organization}-${var.support_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"
  }
}

resource "aws_s3_bucket_acl" "s3_bucket_support_acl" {
  bucket = aws_s3_bucket.s3_bucket_support.id
  acl    = "log-delivery-write"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_support_server_side_encryption" {
  bucket = aws_s3_bucket.s3_bucket_support.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "s3_bucket_support_versioning_config" {
  bucket = aws_s3_bucket.s3_bucket_support.id
  versioning_configuration {
    status = "${var.support_enable_versioning}"
  }
}

resource "aws_s3_bucket_logging" "s3_bucket_support_logging_config" {
  bucket = aws_s3_bucket.s3_bucket_support.id

  target_bucket = "${module.workspace.organization}-${var.logging_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"
  target_prefix = "${aws_s3_bucket.s3_bucket_support.id}/"

  depends_on = [
    aws_s3_bucket.s3_bucket_server_access_logs
  ]
}

resource "aws_ssm_parameter" "ssm_param_support_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/support-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? aws_s3_bucket.s3_bucket_support.arn : aws_s3_bucket.s3_bucket_support.id
}

resource "aws_s3_bucket_public_access_block" "support_bucket_public_access_block" {
  bucket = aws_s3_bucket.s3_bucket_support.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# ######################################################################################################################
# # RAW BUCKET 
# ######################################################################################################################
resource "aws_s3_bucket" "s3_bucket_raw" {
  bucket = "${module.workspace.organization}-${var.raw_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"

  tags = {
    "Resource" = "aws_s3_bucket",
    "Name"     = "${module.workspace.organization}-${var.raw_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"
  }
}

resource "aws_s3_bucket_acl" "s3_bucket_raw_acl" {
  bucket = aws_s3_bucket.s3_bucket_raw.id
  acl    = "log-delivery-write"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_raw_server_side_encryption" {
  bucket = aws_s3_bucket.s3_bucket_raw.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "s3_bucket_raw_versioning_config" {
  bucket = aws_s3_bucket.s3_bucket_raw.id
  versioning_configuration {
    status = "${var.raw_enable_versioning}"
  }
}

resource "aws_s3_bucket_logging" "s3_bucket_raw_logging_config" {
  bucket = aws_s3_bucket.s3_bucket_raw.id

  target_bucket = "${module.workspace.organization}-${var.logging_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"
  target_prefix = "${aws_s3_bucket.s3_bucket_raw.id}/"

  depends_on = [
    aws_s3_bucket.s3_bucket_server_access_logs
  ]
}

resource "aws_ssm_parameter" "ssm_param_raw_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/raw-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? aws_s3_bucket.s3_bucket_raw.arn : aws_s3_bucket.s3_bucket_raw.id
}

resource "aws_s3_bucket_public_access_block" "raw_bucket_public_access_block" {
  bucket = aws_s3_bucket.s3_bucket_raw.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# ######################################################################################################################
# # CLEANED BUCKET 
# ######################################################################################################################
resource "aws_s3_bucket" "s3_bucket_cleaned" {
  bucket = "${module.workspace.organization}-${var.cleaned_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"

  tags = {
    "Resource" = "aws_s3_bucket",
    "Name"     = "${module.workspace.organization}-${var.cleaned_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"
  }
}

resource "aws_s3_bucket_acl" "s3_bucket_cleaned_acl" {
  bucket = aws_s3_bucket.s3_bucket_cleaned.id
  acl    = "log-delivery-write"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_cleaned_server_side_encryption" {
  bucket = aws_s3_bucket.s3_bucket_cleaned.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "s3_bucket_cleaned_versioning_config" {
  bucket = aws_s3_bucket.s3_bucket_cleaned.id
  versioning_configuration {
    status = "${var.cleaned_enable_versioning}"
  }
}

resource "aws_s3_bucket_logging" "s3_bucket_cleaned_logging_config" {
  bucket = aws_s3_bucket.s3_bucket_cleaned.id

  target_bucket = "${module.workspace.organization}-${var.logging_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"
  target_prefix = "${aws_s3_bucket.s3_bucket_cleaned.id}/"

  depends_on = [
    aws_s3_bucket.s3_bucket_server_access_logs
  ]
}

resource "aws_ssm_parameter" "ssm_param_cleaned_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/cleaned-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? aws_s3_bucket.s3_bucket_cleaned.arn : aws_s3_bucket.s3_bucket_cleaned.id
}

resource "aws_s3_bucket_public_access_block" "bucket_cleaned_public_access_block" {
  bucket = aws_s3_bucket.s3_bucket_cleaned.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# ######################################################################################################################
# # CURATED BUCKET 
# ######################################################################################################################
resource "aws_s3_bucket" "s3_bucket_curated" {
  bucket = "${module.workspace.organization}-${var.curated_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"

  tags = {
    "Resource" = "aws_s3_bucket",
    "Name"     = "${module.workspace.organization}-${var.curated_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"
  }
}

resource "aws_s3_bucket_acl" "s3_bucket_curated_acl" {
  bucket = aws_s3_bucket.s3_bucket_curated.id
  acl    = "log-delivery-write"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_curated_server_side_encryption" {
  bucket = aws_s3_bucket.s3_bucket_curated.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "s3_bucket_curated_versioning_config" {
  bucket = aws_s3_bucket.s3_bucket_curated.id
  versioning_configuration {
    status = "${var.curated_enable_versioning}"
  }
}

resource "aws_s3_bucket_logging" "s3_bucket_curated_logging_config" {
  bucket = aws_s3_bucket.s3_bucket_curated.id

  target_bucket = "${module.workspace.organization}-${var.logging_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"
  target_prefix = "${aws_s3_bucket.s3_bucket_curated.id}/"
  depends_on = [
    aws_s3_bucket.s3_bucket_server_access_logs
  ]
}

resource "aws_ssm_parameter" "ssm_param_curated_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/curated-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  overwrite = true
  value     = element(local.export_attributes, count.index) == "arn" ? aws_s3_bucket.s3_bucket_curated.arn : aws_s3_bucket.s3_bucket_curated.id
}

resource "aws_s3_bucket_public_access_block" "bucket_bucket_curated_access_block" {
  bucket = aws_s3_bucket.s3_bucket_curated.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}