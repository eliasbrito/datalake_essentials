#######################################################################################################################
# LOCALS 
#######################################################################################################################
locals {
  secret_data = jsondecode(data.aws_secretsmanager_secret_version.db_secret_version.secret_string)
  jdbc_url = "jdbc:${local.secret_data.engine}://${local.secret_data.host}:${local.secret_data.port}/${local.secret_data.dbname}"
}

######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_secretsmanager_secret_version" "db_secret_version" {
  secret_id = "${secret_secrets_manager_name}"
}

data "aws_ssm_parameter" "private_subnets" {
  count           = 3
  name            = "/${module.workspace.environment}/private-subnet-${count.index}/id"
  with_decryption = true
}

data "aws_ssm_parameter" "az_private_subnets" {
  count           = 3
  name            = "/${module.workspace.environment}/subnet-${count.index}/az"
  with_decryption = true
}

data "aws_ssm_parameter" "lambda_ingestion_sg" {
  name            = "/${terraform.workspace}/lambda-ingestion-sg/id"
  with_decryption = true
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
resource "aws_glue_connection" "glue_connection" {
  connection_properties = {
    JDBC_CONNECTION_URL = "${local.jdbc_url}"
    SECRET_ID           = "${secret_secrets_manager_name}" 
  }

  name = "${module.workspace.organization}-glue-connection-${var.connection_type_name}-${module.workspace.environment}"

    physical_connection_requirements {
        availability_zone      = "${data.aws_ssm_parameter.az_private_subnets[0].value}"
        security_group_id_list = [data.aws_ssm_parameter.lambda_ingestion_sg.value]
        subnet_id              = "${data.aws_ssm_parameter.private_subnets[0].value}"
    }
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "glue_connection" {
  name = "/${module.workspace.environment}/glue-connection-${var.connection_type_name}/name"
  value = "${aws_glue_connection.glue_connection.name}"
  type = "String"
  description = "SSM Parameter store for glue connection for the database"
}