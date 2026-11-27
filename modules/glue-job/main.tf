################################################################################
# RASCUNHOS INTERNOS (Arquivos Python Extras)
################################################################################
locals {
  extra_py_files_filenames = [for file in var.extra_py_files : basename(file)]
  extra_py_files_paths     = [for filename in local.extra_py_files_filenames : "s3://${var.support_bucket_name}${var.script_location_s3}function/${filename}"]
  extra_py_files_parameter = length(var.extra_py_files) > 0 ? { "--extra-py-files" = join(",", local.extra_py_files_paths) } : {}
}

################################################################################
# CONFIGURAÇÃO DE SEGURANÇA 
################################################################################
resource "aws_glue_security_configuration" "this" {
  count = var.kms_key_arn != null ? 1 : 0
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
# GLUE JOB (Processamento)
################################################################################
resource "aws_glue_job" "glue_job" {
  name              = "${var.project_name}-${var.job_name}-${terraform.workspace}"
  role_arn          = var.role_glue_job_arn
  glue_version      = var.glue_version
  number_of_workers = var.number_of_workers
  worker_type       = var.worker_type

  security_configuration = var.kms_key_arn != null ? aws_glue_security_configuration.this[0].name : var.security_configuration_name

  command {
    script_location = "s3://${var.support_bucket_name}${var.script_location_s3}${var.script_file_name}"
  }

  default_arguments = merge(
    {
      "--source_bucket_name"      = var.source_bucket_name
      "--destination_bucket_name" = var.destination_bucket_name
      "--job-bookmark-option"     = lookup(var.bookmark_options, var.arguments["job_bookmark_option"])
      "--job-language"            = var.arguments["job_language"]
      "--enable-job-insights"     = var.arguments["enable_job_insights"]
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