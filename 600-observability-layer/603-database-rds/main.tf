######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}
data "aws_ssm_parameter" "vpc_id" {
  name = "/${module.workspace.environment}/vpc/id"
}
data "aws_ssm_parameter" "security_group_id" {
  name = "/${module.workspace.environment}/openmetadata-sg/id"
}
# para o deploy funcionar no ambiente da e-core fizemos algumas adaptações. Dentre elas usar subnets públicas
data "aws_ssm_parameter" "public_subnet_0_id" {
  name = "/${module.workspace.environment}/public-subnet-0/id"
}
data "aws_ssm_parameter" "public_subnet_1_id" {
  name = "/${module.workspace.environment}/public-subnet-1/id"
}
data "aws_ssm_parameter" "public_subnet_2_id" {
  name = "/${module.workspace.environment}/public-subnet-2/id"
}

# Este deve ser o padrão nos clientes. Subnets privadas
# data "aws_ssm_parameter" "private_subnet_0_id" {
#   name = "/${module.workspace.environment}/private-subnet-0/id"
# }
# data "aws_ssm_parameter" "private_subnet_1_id" {
#   name = "/${module.workspace.environment}/private-subnet-1/id"
# }
# data "aws_ssm_parameter" "private_subnet_2_id" {
#   name = "/${module.workspace.environment}/private-subnet-2/id"
# }

# Na e-core, devido a falta do natgateway, usar subnets públicas
locals {
  private_subnets_list = nonsensitive(split(",", "${data.aws_ssm_parameter.public_subnet_0_id.value},${data.aws_ssm_parameter.public_subnet_1_id.value},${data.aws_ssm_parameter.public_subnet_2_id.value}"))
}

# no cliente, usar subnets privadas
# locals {
#   private_subnets_list = nonsensitive(split(",", "${data.aws_ssm_parameter.private_subnet_0_id.value},${data.aws_ssm_parameter.private_subnet_1_id.value},${data.aws_ssm_parameter.private_subnet_2_id.value}"))
# }

data "aws_ssm_parameter" "rds_secret_version_arn" {
  name = "/${module.workspace.environment}/rds/secret-version-arn"
}

data "aws_ssm_parameter" "rds_secret_id" {
  name = "/${module.workspace.environment}/rds/secret-id"
}

data "aws_secretsmanager_secret_version" "rds_secrets" {
  secret_id = data.aws_ssm_parameter.rds_secret_id.value
}

locals {
  secret_data = jsondecode(data.aws_secretsmanager_secret_version.rds_secrets.secret_string)
}
locals {
  secret_user = local.secret_data["username"]
  secret_pass = local.secret_data["password"]
}


# Criando o DB Subnet Group para a instância RDS
resource "aws_db_subnet_group" "rds_subnet_group" {
  name       = "${module.workspace.organization}-openmetadata-subnet-group-rds-${module.workspace.environment}"
  subnet_ids = local.private_subnets_list

  tags = {
    Name = "${module.workspace.organization}-openmetadata-subnet-group-rds-${module.workspace.environment}"
  }
}

# O trecho abaixo cria um cluster de instâncias AWS. Se for esta solução que procurar, comente o próximo trecho e descomente este.
# resource "aws_rds_cluster" "openmetadata_postgresql" {
#   cluster_identifier           = "${module.workspace.organization}-openmetadata-${module.workspace.environment}"
#   engine                       = var.rds_engine
#   engine_version               = var.rds_engine_version
#   master_username              = local.secret_user
#   master_password              = local.secret_pass
#   database_name                = var.rds_db_name
#   backup_retention_period      = var.rds_backup_retention
#   preferred_backup_window      = var.rds_backup_window
#   preferred_maintenance_window = var.rds_maintenance_window
#   vpc_security_group_ids       = [data.aws_ssm_parameter.security_group_id.value]
#   db_subnet_group_name         = aws_db_subnet_group.rds_subnet_group.name
#   storage_encrypted            = true
#   skip_final_snapshot          = true
# }

# resource "aws_rds_cluster_instance" "cluster_instances" {
#   identifier         = "${module.workspace.organization}-openmetadata-${module.workspace.environment}"
#   cluster_identifier = aws_rds_cluster.openmetadata_postgresql.id
#   instance_class     = var.rds_instance_class
#   engine             = aws_rds_cluster.openmetadata_postgresql.engine
#   engine_version     = aws_rds_cluster.openmetadata_postgresql.engine_version
# }

# Instância AWS RDS não clusterizada
resource "aws_db_instance" "openmetadata_postgresql" {
  identifier              = "${module.workspace.organization}-openmetadata-${module.workspace.environment}"
  engine                  = var.rds_engine
  engine_version          = var.rds_engine_version
  instance_class          = var.rds_instance_class
  allocated_storage       = var.rds_allocated_storage
  storage_type            = var.rds_storage_type
  username                = local.secret_user
  password                = local.secret_pass
  db_name                 = var.rds_db_name
  backup_retention_period = var.rds_backup_retention
  backup_window           = var.rds_backup_window
  maintenance_window      = var.rds_maintenance_window
  vpc_security_group_ids  = [data.aws_ssm_parameter.security_group_id.value]
  db_subnet_group_name    = aws_db_subnet_group.rds_subnet_group.name
  storage_encrypted       = true
  skip_final_snapshot     = true
  publicly_accessible     = true # colocado aqui para permitir o acesso público via endpoint
}

resource "aws_ssm_parameter" "rds_postgres_db_name" {
  name  = "/${module.workspace.environment}/rds_postgres/db_name"
  type  = "String"
  value = var.rds_db_name
}

resource "aws_ssm_parameter" "rds_postgres_endpoint" {
  name  = "/${module.workspace.environment}/rds_postgres/endpoint"
  type  = "String"
  value = aws_db_instance.openmetadata_postgresql.endpoint
}
