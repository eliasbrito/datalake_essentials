######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  type        = string
  default     = "sa-east-1"
}

# ECS CLOUDWATCH
variable "ecs_log_group_name" {
  type        = string
  default     = "ecs"
}
# ECS CLUSTER
variable "ecs_cluster_name" {
  type        = string
  default     = "ecs"
}
