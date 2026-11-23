
data "aws_caller_identity" "current" {}

################################################################################
# SECRETS MANAGER
################################################################################

resource "aws_secretsmanager_secret" "default_secrets" {
    name        = var.secrets_name
    description = "Cofre de segredos seguro do Data Lake"
    
    kms_key_id  = var.kms_key_id 
}