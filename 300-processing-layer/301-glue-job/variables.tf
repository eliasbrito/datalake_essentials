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

variable "glue_version_raw_to_cleaned" {
  type        = string
  description = "The version of Glue to use."
  default     = "4.0"
}
variable "glue_version_cleaned_to_curated" {
  type        = string
  description = "The version of Glue to use."
  default     = "4.0"
}

variable "worker_type_raw_to_cleaned" {
  type        = string
  description = "The type of predefined worker that is allocated when a job runs. Accepts a value of `Standard`, `G.1X`, or `G.2X`."
  default     = "G.1X"
}
variable "worker_type_cleaned_to_curated" {
  type        = string
  description = "The type of predefined worker that is allocated when a job runs. Accepts a value of `Standard`, `G.1X`, or `G.2X`."
  default     = "G.1X"
}

variable "number_of_workers_raw_to_cleaned" {
  type        = number
  description = "The number of workers of a defined `worker_type` that are allocated when a job runs."
  default     = 2
}
variable "number_of_workers_cleaned_to_curated" {
  type        = number
  description = "The number of workers of a defined `worker_type` that are allocated when a job runs."
  default     = 2
}

variable "script_location_raw_to_cleaned" {
  description = "Script location default"
  type        = string
  default     = "s3://datalake-foundation-support-us-east-1-435225306711-dev/job_raw_to_cleaned/script_job_raw_to_cleaned.py"
}
variable "script_location_cleaned_to_curated" {
  description = "Script location default"
  type        = string
  default     = "s3://datalake-foundation-support-us-east-1-435225306711-dev/job_cleaned_to_curated/script_job_cleaned_to_curated.py"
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







