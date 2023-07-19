######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_ssm_parameter" "consumer_bucket_arn" {
  name            = "/${module.workspace.environment}/consumer-bucket/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "consumer_bucket_name" {
  name            = "/${module.workspace.environment}/consumer-bucket/name"
  with_decryption = true
}
######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
module "crawlers"{
    source  = "../../modules/glue-crawler"

    consumer_bucket_arn      = data.aws_ssm_parameter.consumer_bucket_arn.value
    consumer_bucket_name     = data.aws_ssm_parameter.consumer_bucket_name.value
    consumer_crawler_targets = var.consumer_crawler_targets

}
######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "consumer_crawler_arn" {
  name  = "/${module.workspace.environment}/consumer-crawler/arn"
  type  = "String"
  value = module.crawlers.crawler_arn
}
resource "aws_ssm_parameter" "consumer_crawler_name" {
  name  = "/${module.workspace.environment}/consumer-crawler/name"
  type  = "String"
  value = module.crawlers.crawler_name
}

resource "aws_ssm_parameter" "consumer_database_name" {
  name  = "/${module.workspace.environment}/consumer-database/name"
  type  = "String"
  value = "consumer_${module.workspace.environment}"
}
resource "aws_ssm_parameter" "consumer_table_name" {
  name  = "/${module.workspace.environment}/consumer-table/name"
  type  = "String"
  value = "corporativo"
}

resource "aws_ssm_parameter" "consumer_crawler_role_arn" {
  name  = "/${module.workspace.environment}/consumer-crawler-role/arn"
  type  = "String"
  value = module.crawlers.crawler_role
}