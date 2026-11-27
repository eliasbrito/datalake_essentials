#------------------------------------------------------------------------------
# Output
#------------------------------------------------------------------------------

output "cleaned_database_name" {
  description = "Nome do catálogo (database) da camada Cleaned"
  value       = aws_glue_catalog_database.cleaned.name
}

output "curated_database_name" {
  description = "Nome do catálogo (database) da camada Curated"
  value       = aws_glue_catalog_database.curated.name
}

output "cleaned_crawler_name" {
  description = "Nome do Crawler da camada Cleaned"
  value       = aws_glue_crawler.cleaned.name
}

output "curated_crawler_name" {
  description = "Nome do Crawler da camada Curated"
  value       = aws_glue_crawler.curated.name
}