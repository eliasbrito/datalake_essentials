################################################################################
# RASCUNHOS INTERNOS (Normalização de Caminhos e Chave KMS)
################################################################################

locals {
  has_kms_key      = var.kms_key_arn != null && var.kms_key_arn != ""
  clean_script_dir = trim(var.script_location_s3, "/")
  clean_script_key = local.clean_script_dir != "" ? "${local.clean_script_dir}/${trimprefix(var.script_file_name, "/")}" : trimprefix(var.script_file_name, "/")
}

################################################################################
# CONFIGURAÇÃO DE SEGURANÇA (Criptografia via KMS)
################################################################################

resource "aws_glue_security_configuration" "this" {
  count = local.has_kms_key ? 1 : 0
  name  = "${var.project_name}-${var.job_name}-sec-config-${terraform.workspace}"

  encryption_configuration {
    cloudwatch_encryption {
      cloudwatch_encryption_mode = "DISABLED"
    }
    job_bookmarks_encryption {
      job_bookmarks_encryption_mode = "CSE-KMS"
      kms_key_arn                   = var.kms_key_arn
    }
    s3_encryption {
      s3_encryption_mode = "SSE-KMS"
      kms_key_arn        = var.kms_key_arn
    }
  }
}

################################################################################
# GLUE JOB (Processamento Spark)
################################################################################

resource "aws_glue_job" "glue_job" {
  name              = "${var.project_name}-${var.job_name}-${terraform.workspace}"
  role_arn          = var.role_glue_job_arn
  glue_version      = var.glue_version
  number_of_workers = var.number_of_workers
  worker_type       = var.worker_type

  security_configuration = local.has_kms_key ? aws_glue_security_configuration.this[0].name : var.security_configuration_name

  command {
    name            = "glueetl"
    python_version  = "3"
    script_location = "s3://${var.support_bucket_name}/${local.clean_script_key}"
  }

  default_arguments = merge(
    {
      "--source_bucket_name"               = var.source_bucket_name
      "--destination_bucket_name"          = var.destination_bucket_name
      "--job-bookmark-option"              = lookup(var.bookmark_options, lookup(var.arguments, "job_bookmark_option", "disabled"), "job-bookmark-disable")
      "--job-language"                     = lookup(var.arguments, "job_language", "python")
      "--enable-job-insights"              = lookup(var.arguments, "enable_job_insights", "false")
      "--enable-continuous-cloudwatch-log" = "true"
    },
    length(var.extra_py_files) > 0 ? { "--extra-py-files" = join(",", var.extra_py_files) } : {},
    length(var.additional_python_modules) > 0 ? { "--additional-python-modules" = join(",", var.additional_python_modules) } : {},
    var.extra_arguments
  )

  description = var.description
  max_retries = var.max_retries
  timeout     = var.timeout

  execution_property {
    max_concurrent_runs = var.max_concurrent
  }
}