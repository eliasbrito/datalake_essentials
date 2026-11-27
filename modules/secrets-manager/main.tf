################################################################################
# SECRETS MANAGER 
################################################################################

resource "aws_secretsmanager_secret" "default_secrets" {
  name                    = var.secrets_name
  description             = var.description
  kms_key_id              = var.kms_key_id
  recovery_window_in_days = var.recovery_window_in_days
}