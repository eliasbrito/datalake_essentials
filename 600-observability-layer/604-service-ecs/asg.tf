# AutoScaling Group
resource "aws_autoscaling_group" "auto_scalling_group" {
  depends_on                = [aws_vpc_endpoint.ecs_agent, aws_vpc_endpoint.ecs_telemetry, aws_vpc_endpoint.ecs]
  name                      = "${module.workspace.organization}-auto-scalling-${var.prefix}-${module.workspace.environment}"
  min_size                  = var.asg_min_size
  max_size                  = var.asg_max_size
  desired_capacity          = var.asg_desired_capacity
  health_check_type         = "EC2"
  health_check_grace_period = 300
  vpc_zone_identifier       = [data.aws_ssm_parameter.private_subnet_0_id.value, data.aws_ssm_parameter.private_subnet_1_id.value, data.aws_ssm_parameter.private_subnet_2_id.value]

  launch_template {
    id      = aws_launch_template.ec2_configuration.id
    version = "$Latest"
  }

  lifecycle {
    create_before_destroy = true
  }
}