module "workspace" {
    source         = "../../modules/workspace"
    workspace_name = terraform.workspace
}
# ######################################################################################################################
# # Module - Secrets Manager
# ######################################################################################################################
module "secrets_manager" {
  source                   = "../../modules/secrets-manager"
  secrets_name    = "${module.workspace.environment}/${var.secrets_name}"
}