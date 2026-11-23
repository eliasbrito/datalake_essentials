######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_ssm_parameter" "redshift_subnets" {
  count           = 2
  name            = "/${module.workspace.environment}/data-subnet-${count.index}/id"
  with_decryption = true
}

data "aws_ssm_parameter" "redshift_subnets_azs" {
  count           = 2
  name            = "/${module.workspace.environment}/subnet-${count.index}/az"
  with_decryption = true
}

data "aws_ssm_parameter" "redshift_vpc_sg" {
  name            = "/${module.workspace.environment}/redshift-sg/id"
  with_decryption = true
}

data "aws_ssm_parameter" "logging_bucket_name" {
  name            = "/${module.workspace.environment}/logging-bucket/name"
  with_decryption = true
}

######################################################################################################################
# REDSHIFT MASTER CREDENTIALS
######################################################################################################################
resource "random_password" "master_password" {
  length      = 15
  numeric     = true
  upper       = true
  lower       = true
  min_lower   = 3
  min_numeric = 3
  min_upper   = 1
  special     = false
}

resource "aws_secretsmanager_secret" "master_secrets" {
  name                    = "${module.workspace.environment}/redshift-creds/master"
  description             = "Service Account Password for the master"
  recovery_window_in_days = 0
}
resource "aws_secretsmanager_secret_version" "master_version" {
  secret_id = aws_secretsmanager_secret.master_secrets.id
  secret_string = jsonencode({
    username = "admin"
    password = random_password.master_password.result
  })
}
######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
module "redshift_cluster" {
  depends_on = [aws_secretsmanager_secret_version.master_version]
  source     = "terraform-aws-modules/redshift/aws"
  version    = "~> 5.0.0"

  cluster_identifier                  = "${module.workspace.organization}-${var.redshift_cluster_identitfier}-cluster-${module.workspace.environment}"
  node_type                           = local.current_env_config.name.redshift_cluster_node_type
  number_of_nodes                     = local.current_env_config.name.redshift_cluster_number_of_nodes
  snapshot_cluster_identifier         = "${module.workspace.organization}-${var.redshift_cluster_identitfier}-cluster-snapshot-${module.workspace.environment}"
  automated_snapshot_retention_period = 7

  create_random_password = false
  database_name          = "${module.workspace.organization}_${var.redshift_database_name}_${module.workspace.environment}"
  master_username        = jsondecode(aws_secretsmanager_secret_version.master_version.secret_string)["username"]
  master_password        = jsondecode(aws_secretsmanager_secret_version.master_version.secret_string)["password"]

  # DB Subnet Group Inputs
  subnet_ids             = data.aws_ssm_parameter.redshift_subnets[*].value
  vpc_security_group_ids = [data.aws_ssm_parameter.redshift_vpc_sg.value]
  # IAM Roles

  encrypted = true
  logging = {
    enable        = true
    bucket_name   = data.aws_ssm_parameter.logging_bucket_name.value
    s3_key_prefix = "${module.workspace.organization}-${var.redshift_cluster_identitfier}-cluster-${module.workspace.environment}/"
  }
  availability_zone_relocation_enabled = var.availability_zone_relocation_enabled
  availability_zone                    = var.availability_zone
}

######################################################################################################################
# REDSHIFT GLUE CONNECTION
######################################################################################################################

resource "aws_glue_connection" "redshift_connection" {
  connection_properties = {
    JDBC_CONNECTION_URL = "jdbc:redshift://${module.redshift_cluster.cluster_endpoint}/${module.redshift_cluster.cluster_database_name}"
    SECRET_ID           = aws_secretsmanager_secret.master_secrets.name
  }

  name = "${module.workspace.organization}-redshift-cluster-connection-${module.workspace.environment}"

  physical_connection_requirements {
    availability_zone      = data.aws_ssm_parameter.redshift_subnets_azs[0].value
    security_group_id_list = [data.aws_ssm_parameter.redshift_vpc_sg.value]
    subnet_id              = data.aws_ssm_parameter.redshift_subnets[0].value
  }
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "redshift_cluster_host_name" {
  name  = "/${module.workspace.environment}/redshift-cluster/host"
  type  = "String"
  value = module.redshift_cluster.cluster_hostname
}

resource "aws_ssm_parameter" "redshift_cluster_arn" {
  name  = "/${module.workspace.environment}/redshift-cluster/arn"
  type  = "String"
  value = module.redshift_cluster.cluster_arn
}

resource "aws_ssm_parameter" "redshift_cluster_identifier" {
  name  = "/${module.workspace.environment}/redshift-cluster/identifier"
  type  = "String"
  value = module.redshift_cluster.cluster_identifier
}

resource "aws_ssm_parameter" "redshift_glue_connection_name" {
  name  = "/${module.workspace.environment}/redshift-glue-connection/name"
  type  = "String"
  value = aws_glue_connection.redshift_connection.name
}

resource "aws_ssm_parameter" "redshift_credentials_secret" {
  name  = "/${module.workspace.environment}/secret-credentials-redshift/arn"
  type  = "String"
  value = aws_secretsmanager_secret.master_secrets.arn
}
