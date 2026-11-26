locals {
  s3_prefix = trim(var.s3_prefix, "/")
  source_py = "${path.module}/src/data_eng_utils.py"
}

######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_ssm_parameter" "ssm_param_support_bucket_name" {
  name = "/${module.workspace.environment}/support-bucket/name"
}

# Empacota data_eng_utils.py no layout exigido por AWS Lambda Layers (python/data_eng_utils.py)
data "archive_file" "data_eng_utils_layer" {
  type        = "zip"
  output_path = "${path.module}/builds/data_eng_utils_layer.zip"

  source {
    content  = file(local.source_py)
    filename = "python/data_eng_utils.py"
  }
}

######################################################################################################################
# SHARED ARTIFACTS (S3 FOR GLUE + LAMBDA LAYER)
######################################################################################################################
resource "aws_s3_object" "data_eng_utils_py" {
  bucket       = data.aws_ssm_parameter.ssm_param_support_bucket_name.value
  key          = "${local.s3_prefix}/data_eng_utils.py"
  source       = local.source_py
  etag         = filemd5(local.source_py)
  content_type = "text/x-python"
}

resource "aws_s3_object" "data_eng_utils_layer_zip" {
  bucket = data.aws_ssm_parameter.ssm_param_support_bucket_name.value
  key    = "${local.s3_prefix}/data_eng_utils_layer.zip"
  source = data.archive_file.data_eng_utils_layer.output_path
  etag   = data.archive_file.data_eng_utils_layer.output_md5
}

resource "aws_lambda_layer_version" "data_eng_utils" {
  layer_name               = "${module.workspace.organization}-data-eng-utils-${module.workspace.environment}"
  description              = "Shared Data Engineering Python utilities for AWS Glue and AWS Lambda"
  s3_bucket                = aws_s3_object.data_eng_utils_layer_zip.bucket
  s3_key                   = aws_s3_object.data_eng_utils_layer_zip.key
  source_code_hash         = data.archive_file.data_eng_utils_layer.output_base64sha256
  compatible_runtimes      = var.lambda_compatible_runtimes
  compatible_architectures = var.lambda_compatible_architectures
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "data_eng_utils_s3_uri" {
  name      = "/${module.workspace.environment}/shared-libs/data-eng-utils/s3-uri"
  type      = "String"
  value     = "s3://${aws_s3_object.data_eng_utils_py.bucket}/${aws_s3_object.data_eng_utils_py.key}"
  overwrite = true
}

resource "aws_ssm_parameter" "data_eng_utils_lambda_layer_arn" {
  name      = "/${module.workspace.environment}/shared-libs/data-eng-utils/lambda-layer-arn"
  type      = "String"
  value     = aws_lambda_layer_version.data_eng_utils.arn
  overwrite = true
}
