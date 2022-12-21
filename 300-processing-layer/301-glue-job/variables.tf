#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "name_raw_to_cleaned" {
  description = "Job name"
  type        = string
  default     = "raw-to-cleaned"
}
variable "name_cleaned_to_curated" {
  description = "Job name"
  type        = string
  default     = "cleaned-to-curated"
}

variable "script_location_raw_to_cleaned" {
  description = "Script location default"
  type        = string
  default     = "s3://datalake-template-support-us-east-1-435225306711-dev/job_raw_to_cleaned/script_job_raw_to_cleaned.py"
}
variable "script_location_cleaned_to_curated" {
  description = "Script location default"
  type        = string
  default     = "s3://datalake-template-support-us-east-1-435225306711-dev/job_cleaned_to_curated/script_job_cleaned_to_curated.py"
}

variable "arguments_raw_to_cleaned" {
  type    = map(string)
  default = {}
}
variable "arguments_cleaned_to_curated" {
  type    = map(string)
  default = {}
}

variable "language_raw_to_cleaned" {
  default = "python"
}
variable "language_cleaned_to_curated" {
  default = "python"
}

variable "bookmark_raw_to_cleaned" {
  default     = "disabled"
  description = "It can be enabled, disabled or paused."
}
variable "bookmark_cleaned_to_curated" {
  default     = "disabled"
  description = "It can be enabled, disabled or paused."
}


variable "role_arn_raw_to_cleaned" {
  default = ""
  type=string
}
variable "role_arn_cleaned_to_curated" {
  default = ""
  type=string
}







