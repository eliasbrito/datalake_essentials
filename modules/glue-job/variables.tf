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
  description = "A versão do Glue a ser utilizada."
  default     = "4.0"
}

variable "worker_type" {
  type        = string
  description = "O tipo de worker pré-definido alocado quando um job é executado. Aceita os valores Standard, G.1X ou G.2X."
  default     = "G.1X"
}

variable "number_of_workers" {
  type        = number
  description = "O número de workers de um worker_type definido que são alocados quando um job é executado."
  default     = 2
}

variable "script_location_s3" {
  description = "Localização do script no S3"
  type        = string
  default     = ""
}

variable "script_file_name" {
  description = "Nome do arquivo do script"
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
  description = "Descrição do job"
  type        = string
  default     = ""
}

variable "max_retries" {
  description = "O número máximo de vezes para tentar executar este job novamente caso ele falhe"
  type        = number
  default     = 0
}

variable "timeout" {
  description = "Tempo limite de execução do job em minutos"
  type        = number
  default     = 2880
}

variable "max_concurrent" {
  description = "O número máximo de execuções simultâneas permitidas para um job"
  type        = number
  default     = 1
}

variable "arguments" {
  description = "O mapa de argumentos padrão para o job"
  type        = map(string)
  default = {
    job_language        = "python"
    job_bookmark_option = "disabled"
    enable_job_insights = "false"
  }
}

variable "role_glue_job_arn" {
  description = "ARN da role (função de permissão) do Glue Job"
  type        = string
  default     = ""
}

variable "support_bucket_name" {
  description = "Nome do bucket de suporte"
  type        = string
  default     = ""
}

variable "source_bucket_name" {
  description = "Nome do bucket de origem"
  type        = string
  default     = ""
}

variable "destination_bucket_name" {
  description = "Nome do bucket de destino"
  type        = string
  default     = ""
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