data "aws_caller_identity" "current" {}

################################################################################
# DATA INPUT CONFIGURATION 
################################################################################

# --- GLUE JOBS ---
data "aws_ssm_parameter" "job_raw_to_cleaned_name" {
  name = "/${terraform.workspace}/job-raw-to-cleaned/name"
}

data "aws_ssm_parameter" "job_cleaned_to_curated_name" {
  name = "/${terraform.workspace}/job-cleaned-to-curated/name"
}

# --- GLUE CRAWLERS ---
data "aws_ssm_parameter" "cleaned_crawler_name" {
  name = "/${terraform.workspace}/cleaned-crawler/name"
}

data "aws_ssm_parameter" "cleaned_crawler_arn" {
  name = "/${terraform.workspace}/cleaned-crawler/arn"
}

data "aws_ssm_parameter" "curated_crawler_name" {
  name = "/${terraform.workspace}/curated-crawler/name"
}

data "aws_ssm_parameter" "curated_crawler_arn" {
  name = "/${terraform.workspace}/curated-crawler/arn"
}

################################################################################
# ORCHESTRATION MODULE (AWS STEP FUNCTIONS)
################################################################################

module "stepfunction" {
  source = "../../modules/stepfunction"

  project_name = var.project_name
  name         = var.step_function_name

  # Passando as listas de ARNs para o módulo criar as políticas de segurança rigorosas
  glue_job_arns_to_allow = [
    "arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:job/${data.aws_ssm_parameter.job_raw_to_cleaned_name.value}",
    "arn:aws:glue:${var.aws_region}:${data.aws_caller_identity.current.account_id}:job/${data.aws_ssm_parameter.job_cleaned_to_curated_name.value}"
  ]

  glue_crawler_arns_to_allow = [
    data.aws_ssm_parameter.cleaned_crawler_arn.value,
    data.aws_ssm_parameter.curated_crawler_arn.value
  ]

  # Injetando as variáveis dinâmicas dentro do seu arquivo JSON
  state_machine_definition = templatefile("${path.module}/state_machine.json", {
    job_raw_to_cleaned_name     = data.aws_ssm_parameter.job_raw_to_cleaned_name.value
    job_cleaned_to_curated_name = data.aws_ssm_parameter.job_cleaned_to_curated_name.value
    cleaned_crawler_name        = data.aws_ssm_parameter.cleaned_crawler_name.value
    curated_crawler_name        = data.aws_ssm_parameter.curated_crawler_name.value
  })
}

################################################################################
# PARAMETER STORE OUTPUTS 
################################################################################

resource "aws_ssm_parameter" "stepfunction_name" {
  name      = "/${terraform.workspace}/stepfunction/name"
  type      = "String"
  overwrite = true
  value     = module.stepfunction.state_machine_name
}

resource "aws_ssm_parameter" "stepfunction_arn" {
  name      = "/${terraform.workspace}/stepfunction/arn"
  type      = "String"
  overwrite = true
  value     = module.stepfunction.state_machine_arn
}

resource "aws_ssm_parameter" "stepfunction_role_arn" {
  name      = "/${terraform.workspace}/stepfunction/role-arn"
  type      = "String"
  overwrite = true
  value     = module.stepfunction.statemachine_role_arn
}