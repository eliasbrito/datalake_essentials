<<<<<<< HEAD:000-foundation/variables.tf
#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "A região da AWS onde a fundação será implementada"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "O nome global do projeto para tagueamento"
  type        = string
  default     = "DataLake Essentials"
=======
######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  type    = string
  default = ""
}
variable "account_id" {
  description = ""
  type        = string
  default     = ""
}
# BUCKET NAME
variable "logging_bucket_prefix" {
  type    = string
  default = "sal"
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:modules/s3-logging/variables.tf
}