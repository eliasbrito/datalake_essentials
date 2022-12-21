#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "name" {}

variable "aws_region" {
  default = "us-east-1"
}

variable "role_arn" {
  default = ""
  type=string 
}

variable "script_location" {}

variable "command_name" {
  default = ""
}

variable "language" {
  default = "python"
}

variable "bookmark" {
  default     = "disabled"
  description = "It can be enabled, disabled or paused."
}

variable "bookmark_options" {
  type = map(string)

  default = {
    enabled  = "job-bookmark-enable"
    disabled = "job-bookmark-disable"
    paused   = "job-bookmark-pause"
  }
}

variable "description" {
  default = ""
}

variable "max_retries" {
  default = 0
}

variable "timeout" {
  default = 2880
}

variable "max_concurrent" {
  default = 1
}

variable "arguments" {
  type    = map(string)
  default = {}
}

