variable "workspace_name" {
  type        = string
  description = "The name of workspace"
}

variable "organization" {
  type    = string
  default = "datalake-template"
}

variable "context" {
  type    = string
  default = ""
}