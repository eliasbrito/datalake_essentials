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
    script_location = "${var.script_location}"
  }

  default_arguments = {
    "--curated_bucket_name" = "${var.curated_bucket_name}",
    "--cleaned_bucket_name" = "${var.cleaned_bucket_name}",
    "--job-bookmark-option" = "${lookup(var.bookmark_options, var.arguments["job_bookmark_option"])}",
    "--job-language"        = "${var.arguments["job_language"]}"
    "--enable-job-insights" = "${var.arguments["enable_job_insights"]}"
  }

  description = "${var.description}"
  max_retries = "${var.max_retries}"
  timeout     = "${var.timeout}"

  execution_property {
    max_concurrent_runs = "${var.max_concurrent}"
  }
}

resource "null_resource" "entry_point_in_s3" {
  provisioner "local-exec" {
    command = "aws s3 cp ${var.script_location} s3://${var.support_bucket_name}/glue_job/${var.job_name}/"
  }
  triggers = {
    time = timestamp()
  }
}