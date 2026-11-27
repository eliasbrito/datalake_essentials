######################################################################################################################
# TERRAFORM BACKEND
######################################################################################################################
terraform {
  backend "s3" {
    dynamodb_table = "datalake-essentials-terraform-locks" # dynamodb table name. We cannot use variables in this file, so we need to put it hard
    encrypt        = true
  }
}

