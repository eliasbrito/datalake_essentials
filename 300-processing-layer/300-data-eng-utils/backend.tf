#------------------------------------------------------------------------------
# Terraform Backend (Memória Remota com Trava Nativa no S3)
#------------------------------------------------------------------------------

terraform {
  backend "s3" {
    encrypt      = true
    use_lockfile = true
  }
}