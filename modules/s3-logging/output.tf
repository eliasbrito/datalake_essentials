######################################################################################################################
# OUTPUTS
######################################################################################################################
output "bucket_arn" {
  value = aws_s3_bucket.s3_bucket_server_access_logs.arn
}

output "bucket_id" {
  value = aws_s3_bucket.s3_bucket_server_access_logs.id
}