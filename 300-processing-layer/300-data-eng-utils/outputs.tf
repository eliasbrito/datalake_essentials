#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "data_eng_utils_s3_uri" {
  description = "Endereço S3 completo de data_eng_utils.py para uso em --extra-py-files no AWS Glue"
  value       = "s3://${aws_s3_object.data_eng_utils_py.bucket}/${aws_s3_object.data_eng_utils_py.key}"
  sensitive   = true
}

output "data_eng_utils_lambda_layer_arn" {
  description = "Endereço único (ARN com versão) da Lambda Layer publicada"
  value       = aws_lambda_layer_version.data_eng_utils.arn
}

output "data_eng_utils_lambda_layer_version" {
  description = "Número sequencial da versão publicada da Lambda Layer"
  value       = aws_lambda_layer_version.data_eng_utils.version
}