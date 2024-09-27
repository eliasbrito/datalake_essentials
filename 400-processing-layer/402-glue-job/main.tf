######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "ssm_param_support_bucket"{
  name = "/${module.workspace.environment}/support-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_curated_bucket"{
  name = "/${module.workspace.environment}/curated-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_cleaned_bucket"{
  name = "/${module.workspace.environment}/cleaned-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_raw_bucket"{
  name = "/${module.workspace.environment}/raw-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_support_bucket_name"{
  name = "/${module.workspace.environment}/support-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_cleaned_bucket_name"{
  name = "/${module.workspace.environment}/cleaned-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_curated_bucket_name"{
  name = "/${module.workspace.environment}/curated-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_raw_bucket_name"{
  name = "/${module.workspace.environment}/raw-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_curated_database_name"{
  name = "/${module.workspace.environment}/curated-database/name"
} 

data "aws_ssm_parameter" "curated_database_name"{
  name = "/${module.workspace.environment}/curated-database/name"
} 

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
module "glue_raw_to_cleaned" {
  source                  = "../../modules/glue-job"

  job_name                = "${var.name_raw_to_cleaned}"
  role_glue_job_arn       = "${aws_iam_role.role_raw_to_cleaned.arn}"
  number_of_workers       = "${var.number_of_workers_raw_to_cleaned}"
  script_location_s3      = "${var.script_location_s3_raw_to_cleaned}"
  script_file_name        = "${var.script_file_name_raw_to_cleaned}"
  arguments = merge(
    var.arguments_raw_to_cleaned,
    {

    }
  )
  support_bucket_name     = "${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}"
  source_bucket_name      = "${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}"
  destination_bucket_name = "${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}"
  glue_version            = "${var.glue_version_raw_to_cleaned}"
  worker_type             = "${var.worker_type_raw_to_cleaned}"
  description             = "${var.description_raw_to_cleaned}"
  max_retries             = "${var.max_retries_raw_to_cleaned}"
  timeout                 = "${var.timeout_raw_to_cleaned}"
  max_concurrent          = "${var.max_concurrent_raw_to_cleaned}"
}

module "glue_cleaned_to_curated" {
  source                   = "../../modules/glue-job"

  job_name                 = "${var.name_cleaned_to_curated}"
  role_glue_job_arn        = "${aws_iam_role.role_cleaned_to_curated.arn}"
  number_of_workers        = "${var.number_of_workers_cleaned_to_curated}"
  script_location_s3       = "${var.script_location_s3_cleaned_to_curated}"
  script_file_name         = "${var.script_file_name_cleaned_to_curated}"
  arguments = merge(
    var.arguments_cleaned_to_curated,
    {
      conf                       = "${var.parameter_conf_cleaned_to_curated}${data.aws_ssm_parameter.ssm_param_trusted_bucket_name.value}"
      datalake-formats           = "${var.parameter_iceberg_cleaned_to_curated}"
      database                   = "${data.aws_ssm_parameter.curated_database_name.value}"
    }
  )
  support_bucket_name      = "${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}"
  source_bucket_name       = "${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}"
  destination_bucket_name  = "${data.aws_ssm_parameter.ssm_param_curated_bucket_name.value}"
  glue_version             = "${var.glue_version_cleaned_to_curated}"
  worker_type              = "${var.worker_type_cleaned_to_curated}"
  description              = "${var.description_cleaned_to_curated}"
  max_retries              = "${var.max_retries_cleaned_to_curated}"
  timeout                  = "${var.timeout_cleaned_to_curated}"
  max_concurrent           = "${var.max_concurrent_cleaned_to_curated}"
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################

resource "aws_ssm_parameter" "glue_raw_to_cleaned" {
  name  = "/${module.workspace.environment}/job-raw-to-cleaned/name"
  type  = "String"
  value = module.glue_raw_to_cleaned.glue_job_name
}

resource "aws_ssm_parameter" "glue_raw_to_cleaned_arn" {
  name  = "/${module.workspace.environment}/job-raw-to-cleaned/arn"
  type  = "String"
  value = module.glue_raw_to_cleaned.glue_job_arn
}

resource "aws_ssm_parameter" "raw_to_cleaned_role_arn" {
  name      = "/${module.workspace.environment}/job-raw-to-cleaned-role/arn"
  value     = "${aws_iam_role.role_raw_to_cleaned.arn}"
  type      = "String"
}

resource "aws_ssm_parameter" "raw_to_cleaned_role_name" {
  name      = "/${module.workspace.environment}/job-raw-to-cleaned-role/name"
  value     = "${aws_iam_role.role_raw_to_cleaned.name}"
  type      = "String"
}

resource "aws_ssm_parameter" "job_cleaned_to_curated_name" {
  name  = "/${module.workspace.environment}/job-cleaned-to-curated/name"
  value = module.glue_cleaned_to_curated.glue_job_name
  type  = "String"
}

resource "aws_ssm_parameter" "job_cleaned_to_curated_arn" {
  name  = "/${module.workspace.environment}/job-cleaned-to-curated/arn"
  value = module.glue_cleaned_to_curated.glue_job_arn
  type  = "String"
}

resource "aws_ssm_parameter" "cleaned_to_curated_role_arn" {
  name      = "/${module.workspace.environment}/job-cleaned-to-curated-role/arn"
  value     = "${aws_iam_role.role_cleaned_to_curated.arn}"
  type      = "String"
}

resource "aws_ssm_parameter" "cleaned_to_curated_role_name" {
  name      = "/${module.workspace.environment}/job-cleaned-to-curated-role/name"
  value     = "${aws_iam_role.role_cleaned_to_curated.name}"
  type      = "String"
}