#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "job_name" {
  type        = string
  default     = "glue-job"
}

variable "glue_version"{
  type        = string
  description = "The version of Glue to use."
  default     = "4.0"
}

variable "worker_type"{  
  type        = string
  description = "The type of predefined worker that is allocated when a job runs. Accepts a value of `Standard`, `G.1X`, or `G.2X`."
  default     = "G.1X"
}

variable "number_of_workers"{
  type        = number
  description = "The number of workers of a defined `worker_type` that are allocated when a job runs."
  default     = 2
}

variable "script_location_s3" {
  description = "Script location in s3"
  default     = ""
}

variable "script_file_name" {
  description = "Script file name"
  default     = ""
}

variable "bookmark_options" {
  type       = map(string)
  default    = {
    enabled  = "job-bookmark-enable"
    disabled = "job-bookmark-disable"
    paused   = "job-bookmark-pause"
  }
}

variable "description" {
  description = "Description of the job"
  default     = ""
}

variable "max_retries" {
  description = "The maximum number of times to retry this job if it fails"
  default     = 0
}

variable "timeout" {
  description = " The job timeout in minutes"
  default     = 2880
}

variable "max_concurrent" {
  description = "The maximum number of concurrent runs allowed for a job"
  default     = 1
}

variable "arguments" {
  description = "The map of default arguments for the job"
  type        = map(string)
  default     = {
    job_language        = "python"
    job_bookmark_option = "disabled"
    enable_job_insights = "false"
  }
}

variable "role_glue_job_arn" {
  description = "Glue job role arn"
  default     = ""
}

variable "support_bucket_name" {
  description = "Support bucket name"
  default     = ""
}

variable "source_bucket_name" {
  description = "Source bucket name"
  default     = ""
}

variable "destination_bucket_name" {
  description = "Destination bucket name"
  default     = ""
}

variable "extra_py_files" {
  description = "List of S3 URIs (.py, .zip, .whl) passed to Glue via --extra-py-files"
  type        = list(string)
  default     = []
}

variable "additional_python_modules" {
  description = "List of Python packages installed at job startup via --additional-python-modules"
  type        = list(string)
  default     = []
}

variable "extra_arguments" {
  description = "Additional Glue job default_arguments merged into the job configuration"
  type        = map(string)
  default     = {}
}