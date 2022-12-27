#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "job_name" {}

variable "aws_region" {
  default = "us-east-1"
}

variable "role_arn" {
  default = ""
  type=string 
}

variable "glue_version"{
  type        = string
  description = "The version of Glue to use."
  default     = "2.0"
}

variable "worker_type"{  
  type        = string
  description = "The type of predefined worker that is allocated when a job runs. Accepts a value of `Standard`, `G.1X`, or `G.2X`."
  default     = "G.1X"
}

variable "number_of_workers"{
  type        = number
  description = "The number of workers of a defined `worker_type` that are allocated when a job runs."
  default     = 10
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

