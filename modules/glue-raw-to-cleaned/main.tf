data "aws_caller_identity" "current" {}

module "workspace" {
    source         = "../workspace"
    workspace_name = terraform.workspace
}

locals {
  default_arguments = {
    "--job-language"        = "${var.language}"
    "--job-bookmark-option" = "${lookup(var.bookmark_options, var.bookmark)}"
  }
  role_arn = var.role_arn==""?aws_iam_role.role_raw_to_cleaned[0].arn:var.role_arn
}

#------------------------------------------------------------------------------
# Role - Policy
#------------------------------------------------------------------------------
resource "aws_iam_role" "role_raw_to_cleaned" {
  count = var.role_arn==""?1:0
  name = "${module.workspace.organization}-job-raw-to-cleaned-role-${module.workspace.environment}"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "glue.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy" "policy" {
  count = var.role_arn==""?1:0
  name        = "${module.workspace.organization}-job-raw-to-cleaned-policy-${module.workspace.environment}"
  path        = "/"
  description = "Policy to job glue raw to cleaned"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
            "s3:PutObject",
            "s3:GetObject",
            "s3:ListBucketVersions",
            "s3:GetObjectAttributes",
            "s3:ListBucket",
            "s3:GetObjectVersion"
        ],
        Effect = "Allow",
        Resource = [
            "${data.aws_ssm_parameter.ssm_param_support_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_support_bucket.value}/*",
            "${data.aws_ssm_parameter.ssm_param_raw_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_raw_bucket.value}/*",
            "${data.aws_ssm_parameter.ssm_param_cleaned_bucket.value}",
            "${data.aws_ssm_parameter.ssm_param_cleaned_bucket.value}/*"
        ]
      },
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
         Effect   = "Allow",
         Resource = [
             "*"
          ]
       }
    ]
  })
}


resource "aws_iam_role_policy_attachment" "statemachine_attachment" {
  count = var.role_arn==""?1:0
  role       = aws_iam_role.role_raw_to_cleaned[0].name
  policy_arn = aws_iam_policy.policy[0].arn
}

#------------------------------------------------------------------------------
# Glue Job
#------------------------------------------------------------------------------
resource "aws_glue_job" "glue_job" {
  name               = "${module.workspace.organization}-${var.job_name}-${module.workspace.environment}"
  role_arn           = local.role_arn
  glue_version       = "${var.glue_version}"
  number_of_workers  = "${var.number_of_workers}"
  worker_type        = "${var.worker_type}"

  command {
    script_location = "${var.script_location}"
  }

  default_arguments = {
    "--raw_bucket_name" = "${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}",
    "--cleaned_bucket_name"= "${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}"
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
    command = "aws s3 cp src/script_job_raw_to_cleaned.py s3://${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}/job_raw_to_cleaned/"
  }
  triggers = {
    time = timestamp()
  }
}

#------------------------------------------------------------------------------
# Parameter
#------------------------------------------------------------------------------
resource "aws_ssm_parameter" "job_raw_to_cleaned_name" {
  name  = "/${module.workspace.environment}/job-raw-to-cleaned/name"
  type  = "String"
  value = aws_glue_job.glue_job.name
}

resource "aws_ssm_parameter" "raw_to_cleaned_role_arn" {
  name      = "/${module.workspace.environment}/job-raw-to-cleaned-role/arn"
  value     = local.role_arn
  type      = "String"
  overwrite = true
}