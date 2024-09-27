#######################################################################################################################
# THE MODULE BLOCK 
#######################################################################################################################
locals {
  # Obter o nome base dos arquivos Python adicionais
  extra_py_files_filenames = [for file in var.extra_py_files : basename(file)]
  
  # Criar uma lista de caminhos S3 para os arquivos Python adicionais
  extra_py_files_paths = [for filename in local.extra_py_files_filenames : "s3://${var.support_bucket_name}${var.script_location_s3}function/${filename}"]
  
  # Criar um parâmetro para --extra-py-files se houver arquivos adicionais
  extra_py_files_parameter = length(var.extra_py_files) > 0 ? {"--extra-py-files" = join(",", local.extra_py_files_paths)} : {}
}

data "aws_caller_identity" "current" {}

module "workspace" {
    source         = "../workspace"
    workspace_name = terraform.workspace
}
#######################################################################################################################
# GLUE JOB
#######################################################################################################################
resource "aws_glue_job" "glue_job" {
  name               = "${module.workspace.organization}-${var.job_name}-${module.workspace.environment}"
  role_arn           = "${var.role_glue_job_arn}"
  glue_version       = "${var.glue_version}"
  number_of_workers  = "${var.number_of_workers}"
  worker_type        = "${var.worker_type}"

  command {
    script_location = "s3://${var.support_bucket_name}${var.script_location_s3}${var.script_file_name}"
  }

  default_arguments = merge(
    {
    "--source_bucket_name"              = "${var.source_bucket_name}",
    "--destination_bucket_name"         = "${var.destination_bucket_name}",
    },
  local.extra_py_files_parameter,
  {
    for key, value in var.arguments : 
    "--${key}" => value 
  }
  )

  description = "${var.description}"
  max_retries = "${var.max_retries}" 
  timeout     = "${var.timeout}"

  execution_property {
    max_concurrent_runs = "${var.max_concurrent}"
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
