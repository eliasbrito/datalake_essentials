#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "project_name" {
  description = "Nome do projeto para padronização de nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

variable "kms_key_arn" {
  description = "ARN da chave KMS para criptografia do Glue Job"
  type        = string
  default     = null
}

variable "security_configuration_name" {
  description = "Nome de uma configuração de segurança já existente (opcional)"
  type        = string
  default     = null
}

variable "job_name" {
  type    = string
  default = "glue-job"
}

variable "glue_version" {
  type        = string
  description = "The version of Glue to use."
  default     = "4.0"
}

variable "worker_type" {
  type        = string
  description = "The type of predefined worker that is allocated when a job runs. Accepts a value of Standard, G.1X, or G.2X."
  default     = "G.1X"
}

variable "number_of_workers" {
  type        = number
  description = "The number of workers of a defined worker_type that are allocated when a job runs."
  default     = 2
}

variable "script_location_s3" {
  description = "Script location in s3"
  type        = string
  default     = ""
}

variable "script_file_name" {
  description = "Script file name"
  type        = string
  default     = ""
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
  description = "Description of the job"
  type        = string
  default     = ""
}

variable "max_retries" {
  description = "The maximum number of times to retry this job if it fails"
  type        = number
  default     = 0
}

variable "timeout" {
  description = "The job timeout in minutes"
  type        = number
  default     = 2880
}

variable "max_concurrent" {
  description = "The maximum number of concurrent runs allowed for a job"
  type        = number
  default     = 1
}

variable "arguments" {
  description = "The map of default arguments for the job"
  type        = map(string)
  default = {
    job_language        = "python"
    job_bookmark_option = "disabled"
    enable_job_insights = "false"
  }
}

variable "role_glue_job_arn" {
  description = "Glue job role arn"
  type        = string
  default     = ""
}

variable "support_bucket_name" {
  description = "Support bucket name"
  type        = string
  default     = ""
}

variable "source_bucket_name" {
  description = "Source bucket name"
  type        = string
  default     = ""
}

variable "destination_bucket_name" {
  description = "Destination bucket name"
  type        = string
  default     = ""
}

variable "extra_py_files" {
  description = "The Amazon S3 paths to additional Python modules that AWS Glue adds to the Python path before running your script"
  type        = list(string)
  default     = []
}

variable "extra_py_files" {
  description = "Lista de endereços S3 (.py, .zip, .whl) entregues ao Glue via --extra-py-files"
  type        = list(string)
  default     = []
}

variable "additional_python_modules" {
  description = "Lista de bibliotecas Python instaladas ao ligar o Glue Job (ex: pg8000, awswrangler)"
  type        = list(string)
  default     = []
}

variable "extra_arguments" {
  description = "Dicionário opcional de argumentos extras mesclados no default_arguments do Glue Job"
  type        = map(string)
  default     = {}
}