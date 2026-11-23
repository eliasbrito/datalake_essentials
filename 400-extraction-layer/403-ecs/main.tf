######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "ecs_sg_id" {
  name            = "/${terraform.workspace}/ecs-full-load-sg/id"
  with_decryption = true
}

data "aws_ssm_parameter" "ssm_param_raw_bucket_arn" {
  name = "/${module.workspace.environment}/raw-bucket/arn"
}

data "aws_ssm_parameter" "ssm_param_raw_bucket_name" {
  name = "/${module.workspace.environment}/raw-bucket/name"
}

data "aws_ssm_parameter" "private_subnets" {
  count           = 2
  name            = "/${module.workspace.environment}/private-subnet-${count.index}/id"
  with_decryption = true
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################

# ECS TASK DEFINITION 
resource "aws_ecs_task_definition" "ecs_task_definition" {
  family                   = "${module.workspace.organization}-${var.ecr_repository_name}-task-definition-${module.workspace.environment}"
  memory                   = var.ecs_task_definition_memory
  cpu                      = var.ecs_task_definition_cpu
  network_mode             = var.ecs_task_definition_newtwork_mode
  requires_compatibilities = ["${var.ecs_task_definition_requires_compatibilities}"]
  task_role_arn            = aws_iam_role.ecs_task_role.arn
  execution_role_arn       = aws_iam_role.ecs_execution_role.arn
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
          {"name": "REGION", "value":"${var.aws_region}"}           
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
  source             = "../../modules/ecs"
  aws_region         = var.aws_region
  ecs_log_group_name = var.ecs_log_group_name
  ecs_cluster_name   = var.ecs_cluster_name
}

# ECS SECURITY GROUP
resource "aws_security_group" "ecs_full_load_sg" {
  name   = "${module.workspace.organization}-${var.ecs_full_load_name}-${module.workspace.environment}"
  vpc_id = data.aws_ssm_parameter.vpc_id.value
  tags   = { Name = var.ecs_full_load_name }

  lifecycle {
    ignore_changes = [
      name,
    ]
  }
}

resource "aws_security_group_rule" "egress_ecs_full_load" {
  type              = "egress"
  from_port         = -1
  to_port           = -1
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.ecs_full_load_sg.id
}

resource "aws_security_group_rule" "ingress_ecs_full_load" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 65535
  protocol                 = "-1"
  source_security_group_id = aws_security_group.ecs_full_load_sg.id
  security_group_id        = aws_security_group.ecs_full_load_sg.id
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
# CLUSTERS
resource "aws_ssm_parameter" "ssm_param_ecs" {
  name  = "/${module.workspace.environment}/ecs-cluster-full-load/arn"
  type  = "String"
  value = module.ecs_cluster.ecs_cluster_arn
}

# TASK DEFINITION
resource "aws_ssm_parameter" "aws_ecs_task_definition" {
  name  = "/${module.workspace.environment}/ecs-task-definition-full-load/arn"
  value = aws_ecs_task_definition.ecs_task_definition.arn
  type  = "String"
}

# TASK DEFINITION - EXECUTION ROLE
resource "aws_ssm_parameter" "aws_ecs_task_definition_execution_role_arn" {
  name  = "/${module.workspace.environment}/ecs-full-load-execution-task-definition-role/arn"
  value = aws_iam_role.ecs_execution_role.arn
  type  = "String"
}

resource "aws_ssm_parameter" "aws_ecs_task_definition_execution_role_name" {
  name  = "/${module.workspace.environment}/ecs-full-load-execution-task-definition-role/name"
  value = aws_iam_role.ecs_execution_role.name
  type  = "String"
}

# TASK DEFINITION - TASK ROLE
resource "aws_ssm_parameter" "aws_ecs_task_definition_task_role_arn" {
  name  = "/${module.workspace.environment}/ecs-full-load-task-task-definition-role/arn"
  value = aws_iam_role.ecs_task_role.arn
  type  = "String"
}

resource "aws_ssm_parameter" "aws_ecs_task_definition_task_role_name" {
  name  = "/${module.workspace.environment}/ecs-full-load-task-task-definition-role/name"
  value = aws_iam_role.ecs_task_role.name
  type  = "String"
}

# ECR REPOSITORY
resource "aws_ssm_parameter" "aws_ecr_repository" {
  name  = "/${module.workspace.environment}/ecr-repository-full-load/arn"
  value = aws_ecr_repository.ecr_repository.arn
  type  = "String"
}


resource "aws_ssm_parameter" "ecs_full_load_sg" {
  name  = "/${terraform.workspace}/ecs-full-load-sg/id"
  value = aws_security_group.ecs_full_load_sg.id
  type  = "String"
}

resource "aws_ssm_parameter" "ecs_full_load_sg_arn" {
  name  = "/${terraform.workspace}/ecs-full-load-sg/arn"
  value = aws_security_group.ecs_full_load_sg.arn
  type  = "String"
}