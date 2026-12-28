#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------
output "crawler_arn" {
  description = "ARN do AWS Glue Crawler criado"
  value       = aws_glue_crawler.crawler.arn
}

output "crawler_name" {
  description = "Nome do AWS Glue Crawler criado"
  value       = aws_glue_crawler.crawler.name
}

output "glue_catalog_database_name" {
  description = "Nome do AWS Glue Catalog Database criado"
  value       = aws_glue_catalog_database.database.name
}