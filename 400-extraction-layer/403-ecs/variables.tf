######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}

variable "docker_file_path" {
  type    = string
  default = "docker/Dockerfile.full_load"
}

# ECS CLUSTER
variable "ecs_cluster_name" {
  type    = string
  default = "ecs-full-load"
}

variable "subnets_private" {
  type    = list(string)
  default = []
}

# ECR REPOSITORY
variable "ecr_repository_name" {
  type    = string
  default = "ecs-full-load"
}

# ECS CLOUDWATCH
variable "ecs_log_group_name" {
  type    = string
  default = "ecs-full-load"
}

# ECS TASK DEFINITION
variable "ecs_task_definition_name" {
  type    = string
  default = "ecs-full-load"
}

variable "ecs_task_definition_memory" {
  type    = number
  default = 16384
}

variable "ecs_task_definition_cpu" {
  type    = number
  default = 4096
}

variable "ecs_task_definition_newtwork_mode" {
  type    = string
  default = "awsvpc"
}

variable "ecs_task_definition_requires_compatibilities" {
  type    = string
  default = "FARGATE"
}


variable "ecs_full_load_name" {
  type    = string
  default = "ecs-full-load"
}
