#######################################################################################################################
# THE MODULE BLOCK 
#######################################################################################################################
locals {
  extra_py_files_filenames = [for file in var.extra_py_files : basename(file)]
  extra_py_files_paths     = [for filename in local.extra_py_files_filenames : "s3://${var.support_bucket_name}${var.script_location_s3}function/${filename}"]
  extra_py_files_parameter = length(var.extra_py_files) > 0 ? { "--extra-py-files" = join(",", local.extra_py_files_paths) } : {}
}

data "aws_caller_identity" "current" {}

<<<<<<< HEAD
#------------------------------------------------------------------------------
# Glue Job
#------------------------------------------------------------------------------
resource "aws_glue_job" "glue_job" {
  name               = "${var.project_name}-${var.job_name}-${terraform.workspace}"
  role_arn           = var.role_glue_job_arn
  glue_version       = var.glue_version
  number_of_workers  = var.number_of_workers
  worker_type        = var.worker_type
  
  security_configuration = var.security_configuration_name
=======
module "workspace" {
  source         = "../workspace"
  workspace_name = terraform.workspace
}

#######################################################################################################################
# GLUE JOB
#######################################################################################################################
resource "aws_glue_job" "glue_job" {
  name              = "${module.workspace.organization}-${var.job_name}-${module.workspace.environment}"
  role_arn          = var.role_glue_job_arn
  glue_version      = var.glue_version
  number_of_workers = var.number_of_workers
  worker_type       = var.worker_type
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200

  command {
    script_location = "s3://${var.support_bucket_name}${var.script_location_s3}${var.script_file_name}"
  }

<<<<<<< HEAD
  default_arguments = {
    "--source_bucket_name"      = var.source_bucket_name
    "--destination_bucket_name" = var.destination_bucket_name
    "--job-bookmark-option"     = lookup(var.bookmark_options, var.arguments["job_bookmark_option"])
    "--job-language"            = var.arguments["job_language"]
    "--enable-job-insights"     = var.arguments["enable_job_insights"]
  }

  description = var.description
  max_retries = var.max_retries 
=======
  default_arguments = merge(
    {
      "--source_bucket_name"      = "${var.source_bucket_name}",
      "--destination_bucket_name" = "${var.destination_bucket_name}",
    },
    local.extra_py_files_parameter,
    {
      for key, value in var.arguments :
      "--${key}" => value
    }
  )

  description = var.description
  max_retries = var.max_retries
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200
  timeout     = var.timeout

  execution_property {
    max_concurrent_runs = var.max_concurrent
  }
}

resource "null_resource" "entry_point_in_s3" {
  provisioner "local-exec" {
    command = "aws s3 cp src/${var.script_file_name} s3://${var.support_bucket_name}${var.script_location_s3}"
  }
  triggers = {
    time = timestamp()
  }
}

resource "null_resource" "extra_py_files_functions" {
  count = length(local.extra_py_files_parameter) > 0 ? 1 : 0
  provisioner "local-exec" {
    command = join("\n", [for file in var.extra_py_files : "aws s3 cp ${file} s3://${var.support_bucket_name}${var.script_location_s3}function/"])
  }
  triggers = {
    time = timestamp()
  }
}
