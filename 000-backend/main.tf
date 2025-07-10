######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

module "workspace" {
  source         = "../modules/workspace"
  workspace_name = terraform.workspace
}

######################################################################################################################
# RESOURCES
######################################################################################################################
resource "aws_kms_key" "objects" {
  description             = "KMS key is used to encrypt bucket objects"
  deletion_window_in_days = 7
}

data "aws_iam_policy_document" "kms_s3_policy" {
  statement {
    effect = "Allow"
    actions = [
      "kms:Decrypt",
      "kms:DescribeKey",
      "kms:Encrypt",
      "kms:GenerateDataKey*",
      "kms:ReEncrypt*"
    ]
    resources = [aws_kms_key.objects.arn]
  }
}

data "aws_iam_policy_document" "allow_s3_state_assume_role_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    resources = [
      join("", ["arn:aws:iam::", data.aws_caller_identity.current.account_id, ":role/TerraformS3Access*"])
    ]
  }
}

data "aws_iam_policy_document" "assume_role_policy" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "AWS"
      identifiers = [data.aws_caller_identity.current.account_id]
    }
  }
}

resource "aws_iam_role" "S3StateBucketRole" {
  name               = "TerraformS3Access-${data.aws_caller_identity.current.account_id}"
  path               = "/"
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
}

resource "aws_iam_policy" "kms_s3_state_policy" {
  name        = "KMSS3State-${data.aws_caller_identity.current.account_id}"
  path        = "/"
  description = "KMS from S3 State IAM Policy"
  policy      = data.aws_iam_policy_document.kms_s3_policy.json
}

resource "aws_iam_policy" "allow_s3_state_assume_role_policy" {
  name        = "S3StateAssumeRolePolicy-${data.aws_caller_identity.current.account_id}"
  path        = "/"
  description = "Assume Role to access State S3 State"
  policy      = data.aws_iam_policy_document.allow_s3_state_assume_role_policy.json
}

resource "aws_iam_role_policy_attachment" "S3StateBucketRole_attach1" {
  role       = aws_iam_role.S3StateBucketRole.name
  policy_arn = aws_iam_policy.kms_s3_state_policy.arn
}

resource "aws_iam_role_policy_attachment" "S3StateBucketRole_attach2" {
  role       = aws_iam_role.S3StateBucketRole.name
  policy_arn = aws_iam_policy.allow_s3_state_assume_role_policy.arn
}

resource "aws_iam_role_policy_attachment" "S3StateBucketRole_attach3" {
  role       = aws_iam_role.S3StateBucketRole.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}


######################################################################################################################
# BUCKET BACKEND
######################################################################################################################

resource "aws_s3_bucket" "backend_bucket_bucket" {
  bucket = "${var.customer_name}-terraform-${var.aws_region}-${data.aws_caller_identity.current.account_id}-state"

  tags = merge({ "Resource" = "aws_s3_bucket",
    "Name" = "${var.customer_name}-terraform-${var.aws_region}-${data.aws_caller_identity.current.account_id}-state" },
  module.workspace.default_tags)
}

resource "aws_s3_bucket_server_side_encryption_configuration" "backend_bucket_bucket_server_side_encryption" {
  bucket = aws_s3_bucket.backend_bucket_bucket.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "backend_bucket_bucket_versioning_config" {
  bucket = aws_s3_bucket.backend_bucket_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}


# Bloquear acesso público ao bucket
resource "aws_s3_bucket_public_access_block" "backend_bucket_bucket" {
  bucket = aws_s3_bucket.backend_bucket_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Tabela DynamoDB para lock do estado
resource "aws_dynamodb_table" "backend_bucket_bucket" {
  name         = "${var.customer_name}-terraform-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}


