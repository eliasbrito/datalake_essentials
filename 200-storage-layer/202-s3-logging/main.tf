#######################################################################################################################
# LOCALS 
#######################################################################################################################
locals {
  export_attributes = ["arn", "name"]
}

######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################

# LOGGING BUCKET
module "logging_s3_bucket" {
  source                = "../../modules/s3-logging"

  aws_region            = "${var.aws_region}"
  account_id            = "${data.aws_caller_identity.current.account_id}"
  logging_bucket_prefix = "${var.logging_bucket_prefix}"
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "ssm_param_logging_bucket" {
  count     = length(local.export_attributes)
  name      = "/${module.workspace.environment}/logging-bucket/${element(local.export_attributes, count.index)}"
  type      = "String"
  value     = element(local.export_attributes, count.index) == "arn" ? module.logging_s3_bucket.bucket_arn : module.logging_s3_bucket.bucket_id
}