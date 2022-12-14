variable "name" {
  description = "Name of the stepfunction"
  type        = string
  default     = "stepfunction"
}

variable "role_arn" {
  description = "Arn of stepfunction role"
  type        = string
  default     = null
}

variable "type" {
  description = "type of stepfunction"
  type        = string
  default     = "STANDARD"
}