######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "ecs_sg_id" {
  name  = "/${terraform.workspace}/ecs-full-load-sg/id"
  with_decryption = true
}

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

data "aws_ssm_parameter" "glue_connection_mysql_name" {
  name            = "/${terraform.workspace}/glue-connection-mysql/name"
}

data "aws_ssm_parameter" "list_groups_id_bitrix" {
  name      = "/${module.workspace.environment}/list-groups-id-bitrix/ids"
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
# ECS TASK DEFINITION 
resource "aws_ecs_task_definition" "ecs_task_definition" {
  family                   = "${module.workspace.organization}-${var.ecr_repository_name}-task-definition-${module.workspace.environment}"
  memory                   = "${var.ecs_task_definition_memory}"
  cpu                      = "${var.ecs_task_definition_cpu}"
  network_mode             = "${var.ecs_task_definition_newtwork_mode}"
  requires_compatibilities = ["${var.ecs_task_definition_requires_compatibilities}"]
  task_role_arn            = "${aws_iam_role.ecs_task_role.arn}"
  execution_role_arn       = "${aws_iam_role.ecs_execution_role.arn}"
  container_definitions    = <<TASK_DEFINITION
  [
    {
      "essential":true,
      "memory":${var.ecs_task_definition_memory},
      "name":"${module.workspace.organization}-ecs-full-load-${module.workspace.environment}",
      "cpu":${var.ecs_task_definition_cpu},
      "image":"${aws_ecr_repository.ecr_repository.repository_url}:latest",
      "environment": [
          {"name": "RAW_BUCKET_NAME","value":"${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}"},
          {"name": "REGION", "value":"${var.aws_region}"},
          {"name": "SECRET_NAME_BITRIX", "value": "prod/CLIENTE/Bitrix"},
          {"name": "GLUE_CONNECTION_MYSQL", "value": "${data.aws_ssm_parameter.glue_connection_mysql_name.value}"},
          {"name": "LIST_GROUP_IDS_BITRIX", "value": "/${module.workspace.environment}/list-groups-id-bitrix/ids"}                
        ],
      "logConfiguration":{
      "logDriver":"awslogs",
      "options":{
          "awslogs-group":"${module.workspace.organization}-${var.ecs_log_group_name}-log-${module.workspace.environment}",
          "awslogs-region":"${var.aws_region}",
          "awslogs-create-group":"true",
          "awslogs-stream-prefix":"${module.workspace.environment}"
      }
      }
    }
  ]
  TASK_DEFINITION
}

# ECS - CLUSTER
module "ecs_cluster" {
  source                                       = "../../modules/ecs"
  aws_region                                   = "${var.aws_region}"
  ecs_log_group_name                           = "${var.ecs_log_group_name}"
  ecs_cluster_name                             = "${var.ecs_cluster_name}"
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
# CLUSTERS
resource "aws_ssm_parameter" "ssm_param_ecs" {
  name      = "/${module.workspace.environment}/ecs-cluster-full-load/arn"
  type      = "String"
  value     = module.ecs_cluster.ecs_cluster_arn
}

# TASK DEFINITION
resource "aws_ssm_parameter" "aws_ecs_task_definition" {
  name      = "/${module.workspace.environment}/ecs-task-definition-full-load/arn"
  value     = "${aws_ecs_task_definition.ecs_task_definition.arn}"
  type      = "String"
}

# TASK DEFINITION - EXECUTION ROLE
resource "aws_ssm_parameter" "aws_ecs_task_definition_execution_role_arn" {
  name      = "/${module.workspace.environment}/ecs-full-load-execution-task-definition-role/arn"
  value     = aws_iam_role.ecs_execution_role.arn 
  type      = "String"
}
resource "aws_ssm_parameter" "aws_ecs_task_definition_execution_role_name" {
  name      = "/${module.workspace.environment}/ecs-full-load-execution-task-definition-role/name"
  value     = aws_iam_role.ecs_execution_role.name 
  type      = "String"
}

# TASK DEFINITION - TASK ROLE
resource "aws_ssm_parameter" "aws_ecs_task_definition_task_role_arn" {
  name      = "/${module.workspace.environment}/ecs-full-load-task-task-definition-role/arn"
  value     = aws_iam_role.ecs_task_role.arn 
  type      = "String"
}
resource "aws_ssm_parameter" "aws_ecs_task_definition_task_role_name" {
  name      = "/${module.workspace.environment}/ecs-full-load-task-task-definition-role/name"
  value     = aws_iam_role.ecs_task_role.name 
  type      = "String"
}

# ECR REPOSITORY
resource "aws_ssm_parameter" "aws_ecr_repository" {
  name      = "/${module.workspace.environment}/ecr-repository-full-load/arn"
  value     = aws_ecr_repository.ecr_repository.arn 
  type      = "String"
}