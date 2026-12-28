######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_ssm_parameter" "ssm_param_raw_bucket_arn" {
  name = "/${module.workspace.environment}/raw-bucket/arn"
}

data "aws_ssm_parameter" "ssm_param_raw_bucket_name" {
  name = "/${module.workspace.environment}/raw-bucket/name"
}

data "aws_ssm_parameter" "dynamodb_config_ingestion_tables_name" {
  name            = "/${terraform.workspace}/dynamodb-config-ingestion-tables/name"
  with_decryption = true
}

data "aws_ssm_parameter" "dynamodb_config_ingestion_tables_arn" {
  name            = "/${terraform.workspace}/dynamodb-config-ingestion-tables/arn"
  with_decryption = true
}

data "aws_caller_identity" "current" {}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
# Esta layer está aqui para podermos usar a pytz
resource "aws_lambda_layer_version" "aws_wrangler_layer" {
  filename                 = "src/lambda-layer/awswrangler-layer-3.7.2-py3.11-arm64.zip"
  layer_name               = "${module.workspace.organization}-${module.workspace.environment}-wrangler-layer"
  compatible_architectures = ["arm64"]
  compatible_runtimes      = ["python3.11"]
}


# load EVENT LAMBDA
module "load_event_lambda_function" {
  source  = "terraform-aws-modules/lambda/aws"
  version = "7.2.6"

  function_name = "${module.workspace.organization}-load-event-${module.workspace.environment}"
  lambda_role   = aws_iam_role.iam_role_load_event_lambda.arn
  description   = "Lambda responsible for the process of creating the load event according to the parameterization of the Dynamodb table"
  handler       = "main.lambda_handler"
  runtime       = "python3.12"
  #runtime       = "python3.11"
  memory_size   = var.load_event_memory_size
  timeout       = var.load_event_timeout
  architectures = ["arm64"]

  source_path = [
    {
      path             = "src/load_event/"
      pip_requirements = "src/load_event_requirements.txt"
    }
  ]
  layers = [aws_lambda_layer_version.aws_wrangler_layer.arn]

  depends_on = [aws_lambda_layer_version.aws_wrangler_layer]


  environment_variables = {
    REGION                             = "${var.aws_region}"
    STAGE                              = "${module.workspace.environment}"
    DYNAMO_TABLE_NAME_CONFIG_INGESTION = "${data.aws_ssm_parameter.dynamodb_config_ingestion_tables_name.value}"
  }
  create_role = false
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "load_event_lambda_function_parameter_arn" {
  name  = "/${module.workspace.environment}/lambda-function-load-event/arn"
  type  = "String"
  value = module.load_event_lambda_function.lambda_function_arn
  lifecycle {
    ignore_changes = [value]
  }
}
