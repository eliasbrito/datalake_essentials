######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_ssm_parameter" "ssm_param_raw_bucket_arn"{
  name = "/${module.workspace.environment}/raw-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_raw_bucket_name"{
  name = "/${module.workspace.environment}/raw-bucket/name"
} 

data "aws_ssm_parameter" "private_subnets" {
  count           = 2
  name            = "/${module.workspace.environment}/private-subnet-${count.index}/id"
  with_decryption = true
}

data "aws_ssm_parameter" "lambda_ingestion_sg" {
  name            = "/${terraform.workspace}/lambda-ingestion-sg/id"
  with_decryption = true
}

data "aws_caller_identity" "current" {}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
resource "aws_lambda_layer_version" "awswrangler_layer" {
  filename   = "src/lambda-layer/awswrangler-layer-3.8.0-py3.12-arm64.zip"
  layer_name = "${module.workspace.organization}-${module.workspace.environment}-awswrangler-layer"
  compatible_architectures = ["arm64"]
  compatible_runtimes = ["python3.12"]
}

module "ingestion_lambda_function" {
  source  = "terraform-aws-modules/lambda/aws"
  version = "7.2.6"

  function_name = "${module.workspace.organization}-ingestion-${module.workspace.environment}"
  lambda_role   = "${aws_iam_role.iam_role_ingestion_lambda.arn}"
  description   = "Lambda responsible for the data collection and ingestion process in the raw bucket"
  handler       = "main.lambda_handler"
  runtime       = "python3.12"
  memory_size   = 2000
  timeout       = 600
  architectures = ["arm64"]

  source_path = [
    {
      path             = "src/ingestion/"
      pip_requirements = "src/ingestion_requirements.txt"
    }
  ]

    layers = [ aws_lambda_layer_version.awswrangler_layer.arn ]
  
  environment_variables = {
    REGION                = "${var.aws_region}"
    RAW_BUCKET_NAME       = "${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}"
    STAGE                 = "${module.workspace.environment}"
  }
  create_role = false
  vpc_subnet_ids         = "${data.aws_ssm_parameter.private_subnets[*].value}"
  vpc_security_group_ids = ["${data.aws_ssm_parameter.lambda_ingestion_sg.value}"]
}


######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "ingestion_lambda_function_parameter_arn" {
  name      = "/${module.workspace.environment}/ingestion-lambda-function/arn"
  type      = "String"
  value     = module.ingestion_lambda_function.lambda_function_arn
  lifecycle {
    ignore_changes = [value]
  }
  
}
