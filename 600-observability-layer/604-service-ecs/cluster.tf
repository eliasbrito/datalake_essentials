#------------------------------------------------------------------------------
# Cluster ECS EC2
#------------------------------------------------------------------------------

# Instance Profile
resource "aws_iam_instance_profile" "ecs_instance_profile" {
  name = "${module.workspace.organization}-${var.prefix}-profile-${module.workspace.environment}"
  path = "/"
  role = aws_iam_role.ecs_instance_role.id
}

# Security Group EFS
resource "aws_security_group_rule" "security_group_efs" {
  type                     = "ingress"
  security_group_id        = data.aws_ssm_parameter.ssm_param_security_group_efs.value
  to_port                  = 2049
  from_port                = 2049
  protocol                 = "tcp"
  source_security_group_id = data.aws_ssm_parameter.security_group_id.value
}


# Launch Configuration EC2
data "aws_ami" "ec2_ami" {
  filter {
    name   = "name"
    values = [var.ami]
  }

  most_recent = true
  owners      = ["amazon"]
}

resource "aws_launch_template" "ec2_configuration" {
  image_id               = data.aws_ami.ec2_ami.id
  instance_type          = var.instance_type
  name                   = "${module.workspace.organization}-${var.prefix}-template-${module.workspace.environment}"
  vpc_security_group_ids = ["${data.aws_ssm_parameter.security_group_id.value}"]
  user_data = base64encode(<<-EOF
  #!/bin/bash
  echo ECS_CLUSTER=${aws_ecs_cluster.ecs_cluster.name} >> /etc/ecs/ecs.config;
  EOF
  )

  iam_instance_profile {
    name = aws_iam_instance_profile.ecs_instance_profile.name
  }

  lifecycle {
    create_before_destroy = true
  }

}

# CloudWatch LogGroup
resource "aws_cloudwatch_log_group" "ecs_log_group" {
  name = "${module.workspace.organization}-${var.prefix}-log-${module.workspace.environment}"
}

# ECS Cluster
resource "aws_ecs_cluster" "ecs_cluster" {
  name = "${module.workspace.organization}-${var.prefix}-cluster-${module.workspace.environment}"
  configuration {
    execute_command_configuration {
      logging = "OVERRIDE"
      log_configuration {
        cloud_watch_encryption_enabled = true
        cloud_watch_log_group_name     = aws_cloudwatch_log_group.ecs_log_group.name
      }
    }
  }
}

resource "aws_ecs_capacity_provider" "ecs_cluster" {
  name = "${module.workspace.organization}-openmetadata-capacity-provider-${module.workspace.environment}"

  auto_scaling_group_provider {
    auto_scaling_group_arn = aws_autoscaling_group.auto_scalling_group.arn

    managed_scaling {
      maximum_scaling_step_size = 2
      minimum_scaling_step_size = 1
      status                    = "ENABLED"
      target_capacity           = 100
    }
  }
}

resource "aws_ecs_cluster_capacity_providers" "cluster_capacity" {
  cluster_name = aws_ecs_cluster.ecs_cluster.name

  capacity_providers = [aws_ecs_capacity_provider.ecs_cluster.name]

  default_capacity_provider_strategy {
    base              = 1
    weight            = 1
    capacity_provider = aws_ecs_capacity_provider.ecs_cluster.name
  }
}

# ECS Service
resource "aws_ecs_service" "service_openmetadata" {
  depends_on      = [aws_autoscaling_group.auto_scalling_group, aws_vpc_endpoint.ecr, aws_vpc_endpoint.ecr_dkr, aws_vpc_endpoint.ecs_agent, aws_vpc_endpoint.ecs_telemetry, aws_vpc_endpoint.logs, null_resource.build_ecs_extract]
  name            = "${module.workspace.organization}-${var.prefix}-service-${module.workspace.environment}"
  cluster         = aws_ecs_cluster.ecs_cluster.id
  task_definition = aws_ecs_task_definition.ecs_task_definition.arn
  desired_count   = 1
  capacity_provider_strategy {
    capacity_provider = aws_ecs_capacity_provider.ecs_cluster.name
    weight            = 1
  }
}