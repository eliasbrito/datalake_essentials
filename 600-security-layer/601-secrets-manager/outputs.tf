#------------------------------------------------------------------------------
# Outputs
#------------------------------------------------------------------------------

output "created_secrets" {
  description = "Mapa com o nome oficial e o ARN de todos os cofres criados no Secrets Manager"
  value = {
    for key, mod in module.secrets_manager : key => {
      name = mod.secret_name
      arn  = mod.secret_arn
    }
  }
}