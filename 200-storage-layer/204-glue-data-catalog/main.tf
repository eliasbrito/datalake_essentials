######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_ssm_parameter" "cleaned_bucket_arn" {
  name            = "/${module.workspace.environment}/cleaned-bucket/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "cleaned_bucket_name" {
  name            = "/${module.workspace.environment}/cleaned-bucket/name"
  with_decryption = true
}

data "aws_ssm_parameter" "curated_bucket_arn" {
  name            = "/${module.workspace.environment}/curated-bucket/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "curated_bucket_name" {
  name            = "/${module.workspace.environment}/curated-bucket/name"
  with_decryption = true
}
######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
module "cleaned_crawler"{
    source  = "../../modules/glue-crawler"

    bucket_arn            = data.aws_ssm_parameter.cleaned_bucket_arn.value
    bucket_name           = data.aws_ssm_parameter.cleaned_bucket_name.value
    crawler_database_name = var.cleaned_crawler_database_name
    crawler_name          = var.cleaned_crawler_name
    crawler_role          = aws_iam_role.cleaned_crawler_role.name
    crawler_table_prefix  = var.cleaned_crawler_table_prefix
    crawler_targets       = var.cleaned_crawler_targets

}

module "curated_crawler"{
    source  = "../../modules/glue-crawler"

    bucket_arn            = data.aws_ssm_parameter.curated_bucket_arn.value
    bucket_name           = data.aws_ssm_parameter.curated_bucket_name.value
    crawler_database_name = var.curated_crawler_database_name
    crawler_name          = var.curated_crawler_name
    crawler_role          = aws_iam_role.curated_crawler_role.name
    crawler_table_prefix  = var.curated_crawler_table_prefix
    crawler_targets       = var.curated_crawler_targets

}
######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "cleaned_crawler_arn" {
  name  = "/${module.workspace.environment}/cleaned-crawler/arn"
  type  = "String"
  value = module.crawlers.crawler_arn
}
resource "aws_ssm_parameter" "cleaned_crawler_name" {
  name  = "/${module.workspace.environment}/cleaned-crawler/name"
  type  = "String"
  value = module.crawlers.crawler_name
}

resource "aws_ssm_parameter" "cleaned_database_name" {
  name  = "/${module.workspace.environment}/cleaned-database/name"
  type  = "String"
  value = "cleaned_${module.workspace.environment}"
}
resource "aws_ssm_parameter" "cleaned_table_name" {
  name  = "/${module.workspace.environment}/cleaned-table/name"
  type  = "String"
  value = "cleaned"
}

resource "aws_ssm_parameter" "cleaned_crawler_role_arn" {
  name  = "/${module.workspace.environment}/cleaned-crawler-role/arn"
  type  = "String"
  value = aws_iam_role.cleaned_crawler_role.arn
}

resource "aws_ssm_parameter" "curated_crawler_arn" {
  name  = "/${module.workspace.environment}/curated-crawler/arn"
  type  = "String"
  value = module.crawlers.crawler_arn
}
resource "aws_ssm_parameter" "curated_crawler_name" {
  name  = "/${module.workspace.environment}/curated-crawler/name"
  type  = "String"
  value = module.crawlers.crawler_name
}

resource "aws_ssm_parameter" "curated_database_name" {
  name  = "/${module.workspace.environment}/curated-database/name"
  type  = "String"
  value = "curated_${module.workspace.environment}"
}
resource "aws_ssm_parameter" "curated_table_name" {
  name  = "/${module.workspace.environment}/curated-table/name"
  type  = "String"
  value = "cleaned"
}

resource "aws_ssm_parameter" "curated_crawler_role_arn" {
  name  = "/${module.workspace.environment}/curated-crawler-role/arn"
  type  = "String"
  value = aws_iam_role.curated_crawler_role.arn
}