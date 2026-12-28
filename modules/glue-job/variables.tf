#------------------------------------------------------------------------------
# Variables - Globais e Segurança
#------------------------------------------------------------------------------

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

variable "kms_key_arn" {
  description = "Endereço único (ARN) da chave KMS para criptografia do Glue Job"
  type        = string
  default     = null
}

variable "security_configuration_name" {
  description = "Nome de uma configuração de segurança já existente (opcional, usada apenas se kms_key_arn for null)"
  type        = string
  default     = null
}

variable "role_glue_job_arn" {
  description = "Endereço único (ARN) do crachá IAM com as permissões do Glue Job"
  type        = string
  default     = ""
}

#------------------------------------------------------------------------------
# Variables - Identificação e Capacidade (FinOps)
#------------------------------------------------------------------------------

variable "job_name" {
  description = "Nome base do Glue Job (receberá o prefixo do projeto e o sufixo do ambiente)"
  type        = string
  default     = "glue-job"
}

variable "description" {
  description = "Descrição humana explicando a finalidade do Glue Job"
  type        = string
  default     = ""
}

variable "glue_version" {
  description = "Versão do motor AWS Glue utilizada na execução"
  type        = string
  default     = "4.0"
}

variable "worker_type" {
  description = "Porte da máquina (worker) alocada quando o job roda (Standard, G.1X, G.2X, G.4X ou G.8X)"
  type        = string
  default     = "G.1X"
}

variable "number_of_workers" {
  description = "Quantidade de máquinas (workers) alocadas quando o job é executado (mínimo econômico: 2)"
  type        = number
  default     = 2
}

variable "max_retries" {
  description = "Número máximo de tentativas automáticas caso o job falhe"
  type        = number
  default     = 0
}

variable "timeout" {
  description = "Tempo limite máximo de execução do job em minutos (trava FinOps padrão: 60 min)"
  type        = number
  default     = 60
}

variable "max_concurrent" {
  description = "Número máximo de execuções simultâneas permitidas para o mesmo job"
  type        = number
  default     = 1
}

#------------------------------------------------------------------------------
# Variables - Scripts, Buckets e Bibliotecas Compartilhadas
#------------------------------------------------------------------------------

variable "support_bucket_name" {
  description = "Nome do bucket S3 de suporte onde o script Python está armazenado"
  type        = string
  default     = ""
}

variable "source_bucket_name" {
  description = "Nome do bucket S3 de origem de onde os dados serão lidos"
  type        = string
  default     = ""
}

variable "destination_bucket_name" {
  description = "Nome do bucket S3 de destino onde os dados processados serão gravados"
  type        = string
  default     = ""
}

variable "script_location_s3" {
  description = "Caminho da pasta dentro do bucket de suporte onde fica o script Python"
  type        = string
  default     = ""
}

variable "script_file_name" {
  description = "Nome do arquivo .py principal que o Glue Job vai executar"
  type        = string
  default     = ""
}

variable "bookmark_options" {
  description = "Dicionário interno que traduz opções curtas (enabled/disabled/paused) para o formato oficial do AWS Glue"
  type        = map(string)
  default = {
    enabled  = "job-bookmark-enable"
    disabled = "job-bookmark-disable"
    paused   = "job-bookmark-pause"
  }
}

variable "arguments" {
  description = "Mapa de argumentos padrão para linguagem, bookmark e insights do Glue Job"
  type        = map(string)
  default = {
    job_language        = "python"
    job_bookmark_option = "disabled"
    enable_job_insights = "false"
  }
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