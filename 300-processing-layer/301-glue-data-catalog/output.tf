#------------------------------------------------------------------------------
# Output
#------------------------------------------------------------------------------

output "cleaned_database_name" {
  description = "Nome do catálogo (database) da camada Cleaned"
  value       = module.cleaned_crawler.glue_catalog_database_name
}

output "curated_database_name" {
  description = "Nome do catálogo (database) da camada Curated"
  value       = module.curated_crawler.glue_catalog_database_name
}

output "cleaned_crawler_name" {
  description = "Nome do Crawler da camada Cleaned"
  value       = module.cleaned_crawler.crawler_name
}

output "curated_crawler_name" {
  description = "Nome do Crawler da camada Curated"
  value       = module.curated_crawler.crawler_name
}