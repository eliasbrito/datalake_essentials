#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------
output "data_eng_utils_s3_uri" {
  description = "S3 URI of data_eng_utils.py for AWS Glue --extra-py-files"
  value       = "s3://${aws_s3_object.data_eng_utils_py.bucket}/${aws_s3_object.data_eng_utils_py.key}"
}

output "data_eng_utils_lambda_layer_arn" {
  description = "ARN (with version) of the Lambda Layer containing data_eng_utils.py"
  value       = aws_lambda_layer_version.data_eng_utils.arn
}

output "data_eng_utils_lambda_layer_version" {
  description = "Published version number of the data_eng_utils Lambda Layer"
  value       = aws_lambda_layer_version.data_eng_utils.version
}
