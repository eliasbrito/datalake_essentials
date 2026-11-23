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
resource "aws_lambda_layer_version" "aws_pymysql_layer" {
  filename            = "src/lambda-layer/pymysql-layer.zip"
  layer_name          = "${module.workspace.organization}-${module.workspace.environment}-pymysql_layer-layer"
  compatible_runtimes = ["python3.11"]
}
resource "aws_lambda_layer_version" "aws_sqlalchemy_layer" {
  filename            = "src/lambda-layer/sqlalchemy-layer.zip"
  layer_name          = "${module.workspace.organization}-${module.workspace.environment}-sqlalchemy_layer-layer"
  compatible_runtimes = ["python3.11"]
}
# INGESTION EVENT LAMBDA
module "extraction_lambda_function" {
  source  = "terraform-aws-modules/lambda/aws"
  version = "7.2.6"

  function_name = "${module.workspace.organization}-extraction-${module.workspace.environment}"
  lambda_role   = aws_iam_role.iam_role_extraction_lambda.arn
  description   = "Lambda responsible for the process of creating the ingestion event according to the parameterization of the Dynamodb table"
  handler       = "extraction.lambda_handler"
  #runtime       = "python3.12"
  runtime       = "python3.11"
  memory_size   = var.extraction_memory_size
  timeout       = var.extraction_timeout
  architectures = ["arm64"]

  source_path = [
    {
      path             = "src/extraction/"
      pip_requirements = "src/extraction_requirements.txt"
    }
  ]
  layers = [aws_lambda_layer_version.aws_wrangler_layer.arn, aws_lambda_layer_version.aws_pymysql_layer.arn, aws_lambda_layer_version.aws_sqlalchemy_layer.arn]

  depends_on = [aws_lambda_layer_version.aws_wrangler_layer, aws_lambda_layer_version.aws_pymysql_layer, aws_lambda_layer_version.aws_sqlalchemy_layer]


  environment_variables = {
    REGION                             = "${var.aws_region}"
    INGESTION_BUCKET_NAME              = "${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}"
    DYNAMO_TABLE_NAME_CONFIG_INGESTION = "${data.aws_ssm_parameter.dynamodb_config_ingestion_tables_name.value}"
  }
  create_role = false
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "extraction_lambda_function_parameter_arn" {
  name  = "/${module.workspace.environment}/lambda-function-extraction/arn"
  type  = "String"
  value = module.extraction_lambda_function.lambda_function_arn
  lifecycle {
    ignore_changes = [value]
  }
}
