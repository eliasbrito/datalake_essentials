#------------------------------------------------------------------------------
# Terraform Backend
#------------------------------------------------------------------------------

<<<<<<<< HEAD:300-processing-layer/305-api-connector-lambda/backend.tf
terraform {
  backend "s3" {
  }
}
========
bucket = "datalake-essentials-terraform-us-east-1-STG_ACCOUNT_ID-state"
key = "600-observability-layer-603-database-rds"
region = "us-east-1"
>>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:600-observability-layer/603-database-rds/etc/backend/staging.conf
