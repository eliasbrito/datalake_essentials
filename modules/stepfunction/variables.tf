variable "name" {
  description = "Name of the stepfunction"
  type        = string
  default     = "datalake-stepfunctions"
}

variable "type" {
  description = "type of stepfunction"
  type        = string
  default     = "STANDARD"
}