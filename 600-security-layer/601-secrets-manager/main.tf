################################################################################
# DATA INPUT CONFIGURATION (Leitura do Mural de Recados)
################################################################################

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

################################################################################
# SECRETS MANAGER MODULE (Fabrica um Cofre para cada Item de var.secrets)
################################################################################

module "secrets_manager" {
  source   = "../../modules/secrets-manager"
  for_each = var.secrets

  secrets_name            = "${var.project_name}/${terraform.workspace}/${each.key}"
  description             = each.value
  kms_key_id              = data.aws_ssm_parameter.kms_key_arn.value
  recovery_window_in_days = var.recovery_window_in_days
}