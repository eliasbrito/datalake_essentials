output "crawler_arn" {
  value = aws_glue_crawler.consumer_crawler.arn
}

output "crawler_name" {
  value = aws_glue_crawler.consumer_crawler.name
}

output "crawler_role" {
  value = aws_iam_role.consumer_crawler_role.arn
}
