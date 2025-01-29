######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}

variable "stepfunction_error_catch_email_receiver_address" {
    type = string
    default = "elias.brito@e-core.com" # depois de testar com meu e-mail voltar para "<e-mail>"
}