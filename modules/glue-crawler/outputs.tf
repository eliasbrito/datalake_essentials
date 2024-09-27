output "crawler_arn" {
  value = "${aws_glue_crawler.crawler.arn}"
}

output "crawler_name" {
  value = "${aws_glue_crawler.crawler.name}"
}

output "glue_catalog_database_name" {
  value = "${aws_glue_catalog_database.database.name}"
}