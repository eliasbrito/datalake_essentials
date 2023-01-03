# ######################################################################################################################
# # CRAWLERS - Cleaned and Curated
# ######################################################################################################################
module "glue_crawlers" {
  source                       = "../../modules/glue-crawler"
  #Cleaned
  cleaned_crawler_database     = "${var.cleaned_crawler_database}"
  cleaned_crawler_name         = "${var.cleaned_crawler_name}"
  cleaned_crawler_table_prefix = "${var.cleaned_crawler_table_prefix}"
  cleaned_crawler_targets      = "${var.cleaned_crawler_targets}"
  #Curated
  curated_crawler_database     = "${var.curated_crawler_database}"
  curated_crawler_name         = "${var.curated_crawler_name}"
  curated_crawler_table_prefix = "${var.curated_crawler_table_prefix}"
  curated_crawler_targets      = "${var.curated_crawler_targets}"
}