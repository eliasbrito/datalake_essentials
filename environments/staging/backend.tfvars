#------------------------------------------------------------------------------
# Terraform Backend - Ambiente de Staging (Homologação)
#------------------------------------------------------------------------------
bucket         = "datalake-essentials-terraform-555555555555-state" 
region         = "us-east-1"
dynamodb_table = "terraform-state-lock-staging"                     