#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {
  default = "us-east-1"
}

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

variable "script_location_s3_raw_to_cleaned" {
  description = "Script location in S3"
  type        = string
  default     = "/glue_job/job_raw_to_cleaned/script_job_raw_to_cleaned.py"
}
variable "script_location_s3_cleaned_to_curated" {
  description = "Script location in S3"
  type        = string
  default     = "/glue_job/job_cleaned_to_curated/script_job_cleaned_to_curated.py"
}

variable "script_location_raw_to_cleaned" {
  description = "Local script location"
  type        = string
  default     = "src/script_job_raw_to_cleaned.py"
}
variable "script_location_cleaned_to_curated" {
  description = "Local script location"
  type        = string
  default     = "src/script_job_cleaned_to_curated.py"
}

variable "arguments_raw_to_cleaned" {
  description = "The map of default arguments for the job"
  type        = map(string)
  default     = {
    job_language        = "python"
    job_bookmark_option = "disabled"
    enable_job_insights = "false"
  }
}
variable "arguments_cleaned_to_curated" {
  description = "The map of default arguments for the job"
  type        = map(string)
  default     = {
    job_language        = "python"
    job_bookmark_option = "disabled"
    enable_job_insights = "false"
  }
}

variable "support_bucket_name" {
  description = "Support bucket name"
  type        = string
  default     = "support"
}

variable "raw_bucket_name" {
  description = "Raw bucket name"
  type        = string
  default     = "raw"
}

variable "cleaned_bucket_name" {
  description = "Cleaned bucket name"
  type        = string
  default     = "cleaned"
}

variable "curated_bucket_name" {
  description = "Curated bucket name"
  type        = string
  default     = "curated"
}

variable "glue_version_cleaned_to_curated"{
  type        = string
  description = "The version of Glue to use."
  default     = "4.0"
}
variable "glue_version_raw_to_cleaned"{
  type        = string
  description = "The version of Glue to use."
  default     = "4.0"
}

variable "worker_type_cleaned_to_curated"{  
  type        = string
  description = "The type of predefined worker that is allocated when a job runs. Accepts a value of `Standard`, `G.1X`, or `G.2X`."
  default     = "G.1X"
}
variable "worker_type_raw_to_cleaned"{  
  type        = string
  description = "The type of predefined worker that is allocated when a job runs. Accepts a value of `Standard`, `G.1X`, or `G.2X`."
  default     = "G.1X"
}

variable "description_cleaned_to_curated" {
  description = "Description of the job"
  default     = "Glue job responsible for processing bucket data from cleaned to curated"
}
variable "description_raw_to_cleaned" {
  description = "Description of the job"
  default     = "Glue job responsible for processing bucket data from raw to cleaned"
}

variable "max_retries_cleaned_to_curated" {
  description = "The maximum number of times to retry this job if it fails"
  default     = 0
}
variable "max_retries_raw_to_cleaned" {
  description = "The maximum number of times to retry this job if it fails"
  default     = 0
}

variable "timeout_cleaned_to_curated" {
  description = "The job timeout in minutes"
  default     = 2880
}
variable "timeout_raw_to_cleaned" {
  description = "The job timeout in minutes"
  default     = 2880
}

variable "max_concurrent_cleaned_to_curated" {
  description = "The maximum number of concurrent runs allowed for a job"
  default     = 1
}
variable "max_concurrent_raw_to_cleaned" {
  description = "The maximum number of concurrent runs allowed for a job"
  default     = 1
}
