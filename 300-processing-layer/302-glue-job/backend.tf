#------------------------------------------------------------------------------
# Terraform Backend
#------------------------------------------------------------------------------

terraform {
  backend "s3" {
    dynamodb_table = "datalake-essentials-terraform-locks"
    encrypt        = true
  }
}