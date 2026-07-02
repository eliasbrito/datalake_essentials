################################################################################
# DATA INPUT CONFIGURATION
################################################################################

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

################################################################################
# SECRETS MANAGER MODULE
################################################################################

module "secrets_manager" {
  source       = "../../modules/secrets-manager"
  secrets_name = "${terraform.workspace}/${var.secrets_name}"
  
  kms_key_id   = data.aws_ssm_parameter.kms_key_arn.value 
}