######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "datalake-essentials"
}

variable "name_raw_to_cleaned" {
  description = "Nome do job"
  type        = string
  default     = "raw-to-cleaned"
}

variable "name_cleaned_to_curated" {
  description = "Nome do job"
  type        = string
  default     = "cleaned-to-curated"
}

variable "number_of_workers_raw_to_cleaned" {
  type        = number
  description = "O número de workers de um `worker_type` definido que são alocados quando um job é executado."
  default     = 5
}

variable "number_of_workers_cleaned_to_curated" {
  type        = number
  description = "O número de workers de um `worker_type` definido que são alocados quando um job é executado."
  default     = 5
}

variable "script_location_s3_raw_to_cleaned" {
  description = "Localização do script no S3"
  type        = string
  default     = "/glue_job/job_raw_to_cleaned/"
}

variable "script_location_s3_cleaned_to_curated" {
  description = "Localização do script no S3"
  type        = string
  default     = "/glue_job/job_cleaned_to_curated/"
}

variable "script_file_name_raw_to_cleaned" {
  description = "Nome do arquivo do script de raw para cleaned"
  type        = string
  default     = "script_job_raw_to_cleaned.py"
}

variable "script_file_name_cleaned_to_curated" {
  description = "Nome do arquivo do script de cleaned para curated"
  type        = string
  default     = "script_job_cleaned_to_curated.py"
}

variable "arguments_raw_to_cleaned" {
  description = "O mapa de argumentos padrão para o job"
  type        = map(string)
  default = {
    job_language        = "python"
    job_bookmark_option = "disabled"
    enable_job_insights = "false"
  }
}

variable "arguments_cleaned_to_curated" {
  description = "O mapa de argumentos padrão para o job"
  type        = map(string)
  default = {
    job_language        = "python"
    job_bookmark_option = "enabled"
    enable_job_insights = "false"
  }
}

variable "glue_version_cleaned_to_curated" {
  type        = string
  description = "A versão do Glue a ser utilizada."
  default     = "4.0"
}

variable "glue_version_raw_to_cleaned" {
  type        = string
  description = "A versão do Glue a ser utilizada."
  default     = "4.0"
}

variable "worker_type_cleaned_to_curated" {
  type        = string
  description = "O tipo de worker pré-definido alocado quando um job é executado. Aceita os valores `Standard`, `G.1X` ou `G.2X`."
  default     = "G.1X"
}

variable "worker_type_raw_to_cleaned" {
  type        = string
  description = "O tipo de worker pré-definido alocado quando um job é executado. Aceita os valores `Standard`, `G.1X` ou `G.2X`."
  default     = "G.1X"
}

variable "description_cleaned_to_curated" {
  description = "Descrição do job"
  default     = "Glue job responsible for processing bucket data from cleaned to curated"
}

variable "description_raw_to_cleaned" {
  description = "Descrição do job"
  default     = "Glue job responsible for processing bucket data from raw to cleaned"
}

variable "max_retries_cleaned_to_curated" {
  description = "O número máximo de vezes para tentar executar este job novamente caso ele falhe"
  default     = 0
}

variable "max_retries_raw_to_cleaned" {
  description = "O número máximo de vezes para tentar executar este job novamente caso ele falhe"
  default     = 0
}

variable "timeout_cleaned_to_curated" {
  description = "Tempo limite de execução do job em minutos"
  default     = 2880
}

variable "timeout_raw_to_cleaned" {
  description = "Tempo limite de execução do job em minutos"
  default     = 2880
}

variable "max_concurrent_cleaned_to_curated" {
  description = "O número máximo de execuções simultâneas permitidas para um job"
  default     = 1
}

variable "max_concurrent_raw_to_cleaned" {
  description = "O número máximo de execuções simultâneas permitidas para um job"
  default     = 1
}

variable "extra_py_files_raw_to_cleaned" {
  description = "Os caminhos no Amazon S3 para o módulo adicional com as funções utilizadas"
  default     = ["src/functions/functions_raw_to_cleaned.py"]
}

variable "extra_py_files_cleaned_to_curated" {
  description = "Os caminhos no Amazon S3 para o módulo adicional com as funções utilizadas"
  default     = ["src/functions/functions_cleaned_to_curated.py"]
}

variable "parameter_iceberg_cleaned_to_curated" {
  description = "Parâmetro iceberg do job"
  default     = "iceberg"
}

variable "parameter_conf_cleaned_to_curated" {
  description = "Parâmetro de configuração (conf) do job"
  default     = "spark.sql.extensions=org.apache.iceberg.spark.extensions.IcebergSparkSessionExtensions --conf spark.sql.catalog.glue_catalog=org.apache.iceberg.spark.SparkCatalog --conf spark.sql.catalog.glue_catalog.warehouse=s3://"
}