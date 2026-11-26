data "aws_caller_identity" "current" {}

module "workspace" {
    source         = "../workspace"
    workspace_name = terraform.workspace
}
#------------------------------------------------------------------------------
# Glue Job
#------------------------------------------------------------------------------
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