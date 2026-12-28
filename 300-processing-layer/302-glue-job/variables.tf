################################################################################
# VARIÁVEIS GLOBAIS
################################################################################

variable "aws_region" {
  description = "A região da AWS onde os Glue Jobs serão criados"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "O nome global do projeto para padronização de nomenclatura e tags"
  type        = string
  default     = "datalake-essentials"
}

################################################################################
# NOMES E DESCRIÇÕES DOS GLUE JOBS
################################################################################

variable "name_raw_to_cleaned" {
  description = "Nome base do Glue Job que processa dados de raw para cleaned"
  type        = string
  default     = "raw-to-cleaned"
}

variable "name_cleaned_to_curated" {
  description = "Nome base do Glue Job que processa dados de cleaned para curated"
  type        = string
  default     = "cleaned-to-curated"
}

variable "description_raw_to_cleaned" {
  description = "Descrição do Glue Job de transformação de raw para cleaned"
  type        = string
  default     = "Glue Job responsável por limpar e padronizar dados do bucket raw para o bucket cleaned"
}

variable "description_cleaned_to_curated" {
  description = "Descrição do Glue Job de transformação de cleaned para curated"
  type        = string
  default     = "Glue Job responsável por enriquecer e modelar dados do bucket cleaned para o bucket curated"
}

################################################################################
# CAPACIDADE E FINOPS 
################################################################################

variable "glue_version_raw_to_cleaned" {
  description = "Versão do motor AWS Glue utilizada no job raw para cleaned"
  type        = string
  default     = "4.0"
}

variable "glue_version_cleaned_to_curated" {
  description = "Versão do motor AWS Glue utilizada no job cleaned para curated"
  type        = string
  default     = "4.0"
}

variable "worker_type_raw_to_cleaned" {
  description = "Tipo de máquina (worker) alocada no job raw para cleaned (G.1X, G.2X, G.4X ou G.8X)"
  type        = string
  default     = "G.1X"
}

variable "worker_type_cleaned_to_curated" {
  description = "Tipo de máquina (worker) alocada no job cleaned para curated (G.1X, G.2X, G.4X ou G.8X)"
  type        = string
  default     = "G.1X"
}

variable "number_of_workers_raw_to_cleaned" {
  description = "Quantidade de máquinas (workers) alocadas no job raw para cleaned (mínimo econômico: 2)"
  type        = number
  default     = 2
}

variable "number_of_workers_cleaned_to_curated" {
  description = "Quantidade de máquinas (workers) alocadas no job cleaned para curated (mínimo econômico: 2)"
  type        = number
  default     = 2
}

variable "timeout_raw_to_cleaned" {
  description = "Tempo limite máximo de execução em minutos para o job raw para cleaned (trava FinOps)"
  type        = number
  default     = 60
}

variable "timeout_cleaned_to_curated" {
  description = "Tempo limite máximo de execução em minutos para o job cleaned para curated (trava FinOps)"
  type        = number
  default     = 60
}

variable "max_retries_raw_to_cleaned" {
  description = "Número máximo de tentativas automáticas caso o job raw para cleaned falhe"
  type        = number
  default     = 0
}

variable "max_retries_cleaned_to_curated" {
  description = "Número máximo de tentativas automáticas caso o job cleaned para curated falhe"
  type        = number
  default     = 0
}

variable "max_concurrent_raw_to_cleaned" {
  description = "Número máximo de execuções simultâneas permitidas para o job raw para cleaned"
  type        = number
  default     = 1
}

variable "max_concurrent_cleaned_to_curated" {
  description = "Número máximo de execuções simultâneas permitidas para o job cleaned para curated"
  type        = number
  default     = 1
}

################################################################################
# SCRIPTS E ARGUMENTOS PADRÃO
################################################################################

variable "script_location_s3_raw_to_cleaned" {
  description = "Pasta dentro do bucket support onde fica salvo o script raw para cleaned"
  type        = string
  default     = "/glue_job/job_raw_to_cleaned/"
}

variable "script_location_s3_cleaned_to_curated" {
  description = "Pasta dentro do bucket support onde fica salvo o script cleaned para curated"
  type        = string
  default     = "/glue_job/job_cleaned_to_curated/"
}

variable "script_file_name_raw_to_cleaned" {
  description = "Nome do arquivo Python do script de raw para cleaned"
  type        = string
  default     = "script_job_raw_to_cleaned.py"
}

variable "script_file_name_cleaned_to_curated" {
  description = "Nome do arquivo Python do script de cleaned para curated"
  type        = string
  default     = "script_job_cleaned_to_curated.py"
}

variable "arguments_raw_to_cleaned" {
  description = "Mapa de argumentos padrão para o Glue Job de raw para cleaned"
  type        = map(string)
  default = {
    job_language        = "python"
    job_bookmark_option = "disabled"
    enable_job_insights = "false"
  }
}

variable "arguments_cleaned_to_curated" {
  description = "Mapa de argumentos padrão para o Glue Job de cleaned para curated"
  type        = map(string)
  default = {
    job_language        = "python"
    job_bookmark_option = "enabled"
    enable_job_insights = "false"
  }
}