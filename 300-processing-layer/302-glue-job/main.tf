######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}
data "aws_ssm_parameter" "ssm_param_support_bucket_name"{
    name = "/${terraform.workspace}/support-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_cleaned_bucket_name"{
    name = "/${terraform.workspace}/cleaned-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_curated_bucket_name"{
    name = "/${terraform.workspace}/curated-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_raw_bucket_name"{
    name = "/${terraform.workspace}/raw-bucket/name"
} 

################################################################################
# UPLOAD DOS SCRIPTS PYTHON PARA O BUCKET DE SUPORTE
################################################################################

resource "aws_s3_object" "upload_script_raw_to_cleaned" {
  bucket = data.aws_ssm_parameter.ssm_param_support_bucket_name.value
  key    = "glue_job/job_raw_to_cleaned/${var.script_file_name_raw_to_cleaned}"
  source = "${path.module}/src/script_job_raw_to_cleaned.py"
  
  # O etag garante que o Terraform só fará um novo upload se você alterar o código .py!
  etag   = filemd5("${path.module}/src/script_job_raw_to_cleaned.py") 
}

resource "aws_s3_object" "upload_script_cleaned_to_curated" {
  bucket = data.aws_ssm_parameter.ssm_param_support_bucket_name.value
  key    = "glue_job/job_cleaned_to_curated/${var.script_file_name_cleaned_to_curated}"
  source = "${path.module}/src/script_job_cleaned_to_curated.py"
  etag   = filemd5("${path.module}/src/script_job_cleaned_to_curated.py")
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
module "glue_raw_to_cleaned" {
  source                  = "../../modules/glue-job"

  job_name                = var.name_raw_to_cleaned
  role_glue_job_arn       = aws_iam_role.role_raw_to_cleaned.arn
  number_of_workers       = var.number_of_workers_raw_to_cleaned
  script_location_s3      = var.script_location_s3_raw_to_cleaned
  script_file_name        = var.script_file_name_raw_to_cleaned
  arguments               = var.arguments_raw_to_cleaned
  support_bucket_name     = data.aws_ssm_parameter.ssm_param_support_bucket_name.value
  source_bucket_name      = data.aws_ssm_parameter.ssm_param_raw_bucket_name.value
  destination_bucket_name = data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value
  kms_key_arn             = data.aws_ssm_parameter.kms_key_arn.value
  glue_version            = var.glue_version_raw_to_cleaned
  worker_type             = var.worker_type_raw_to_cleaned
  description             = var.description_raw_to_cleaned
  max_retries             = var.max_retries_raw_to_cleaned
  timeout                 = var.timeout_raw_to_cleaned
  max_concurrent          = var.max_concurrent_raw_to_cleaned
}

module "glue_cleaned_to_curated" {
  source                  = "../../modules/glue-job"

  job_name                = var.name_cleaned_to_curated
  role_glue_job_arn       = aws_iam_role.role_cleaned_to_curated.arn
  number_of_workers       = var.number_of_workers_cleaned_to_curated
  script_location_s3      = var.script_location_s3_cleaned_to_curated
  script_file_name        = var.script_file_name_cleaned_to_curated
  arguments               = var.arguments_cleaned_to_curated
  support_bucket_name     = data.aws_ssm_parameter.ssm_param_support_bucket_name.value
  source_bucket_name      = data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value
  destination_bucket_name = data.aws_ssm_parameter.ssm_param_curated_bucket_name.value
  kms_key_arn             = data.aws_ssm_parameter.kms_key_arn.value
  glue_version            = var.glue_version_cleaned_to_curated
  worker_type             = var.worker_type_cleaned_to_curated
  description             = var.description_cleaned_to_curated
  max_retries             = var.max_retries_cleaned_to_curated
  timeout                 = var.timeout_cleaned_to_curated
  max_concurrent          = var.max_concurrent_cleaned_to_curated
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################

resource "aws_ssm_parameter" "glue_raw_to_cleaned" {
  name  = "/${terraform.workspace}/job-raw-to-cleaned/name"
  type  = "String"
  value = module.glue_raw_to_cleaned.glue_job_name
}

resource "aws_ssm_parameter" "raw_to_cleaned_role_arn" {
  name      = "/${terraform.workspace}/job-raw-to-cleaned-role/arn"
  value     = aws_iam_role.role_raw_to_cleaned.arn
  type      = "String"
  overwrite = true
}

resource "aws_ssm_parameter" "raw_to_cleaned_role_name" {
  name      = "/${terraform.workspace}/job-raw-to-cleaned-role/name"
  value     = aws_iam_role.role_raw_to_cleaned.name
  type      = "String"
  overwrite = true
}

resource "aws_ssm_parameter" "job_cleaned_to_curated_name" {
  name  = "/${terraform.workspace}/job-cleaned-to-curated/name"
  type  = "String"
  value = module.glue_cleaned_to_curated.glue_job_name
}

resource "aws_ssm_parameter" "cleaned_to_curated_role_arn" {
  name      = "/${terraform.workspace}/job-cleaned-to-curated-role/arn"
  value     = aws_iam_role.role_cleaned_to_curated.arn
  type      = "String"
  overwrite = true
}

resource "aws_ssm_parameter" "cleaned_to_curated_role_name" {
  name      = "/${terraform.workspace}/job-cleaned-to-curated-role/name"
  value     = aws_iam_role.role_cleaned_to_curated.name
  type      = "String"
  overwrite = true
}