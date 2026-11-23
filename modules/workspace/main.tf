#######################################################################################################################
# LOCALS 
#######################################################################################################################
locals {
  name          = "${var.organization}-${var.workspace_name}"
  workspace_tks = split("-", local.name)
  context       = var.context == "" ? join("-", slice(local.workspace_tks, 0, length(local.workspace_tks) - 1)) : var.context
  environment   = var.workspace_name
}
