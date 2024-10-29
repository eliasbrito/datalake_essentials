#######################################################################################################################
# THE MODULE BLOCK 
#######################################################################################################################
module "workspace" {
  source         = "../workspace"
  workspace_name = terraform.workspace
}

#######################################################################################################################
# ECS - FARGATE
#######################################################################################################################

# ECS CLOUDWATCH
resource "aws_cloudwatch_log_group" "ecs_log_group" {
  name = "${module.workspace.organization}-${var.ecs_log_group_name}-log-${module.workspace.environment}"
}

# ECS CLUSTER
resource "aws_ecs_cluster" "ecs_cluster" {
  name = "${module.workspace.organization}-${var.ecs_cluster_name}-cluster-${module.workspace.environment}"

  configuration {
    execute_command_configuration {
      logging    = "OVERRIDE"

      log_configuration {
        cloud_watch_encryption_enabled = true
        cloud_watch_log_group_name     = aws_cloudwatch_log_group.ecs_log_group.name
      }
    }
  }
}

resource "aws_ecs_cluster_capacity_providers" "ecs_cluster" {
  cluster_name = aws_ecs_cluster.ecs_cluster.name

  capacity_providers = ["FARGATE"]

  default_capacity_provider_strategy {
    base              = 1
    weight            = 10
    capacity_provider = "FARGATE"
  }
}