#------------------------------------------------------------------------------
# Terraform Backend - Ambiente de Prod
#------------------------------------------------------------------------------

bucket         = "datalake-essentials-terraform-123456789012-state" 
region         = "us-east-1"
dynamodb_table = "terraform-state-lock"