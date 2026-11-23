data "aws_ssm_parameter" "vpc_id" {
  name = "/${module.workspace.environment}/vpc/id"
}
data "aws_ssm_parameter" "public_subnet_0_id" {
  name = "/${module.workspace.environment}/public-subnet-0/id"
}
data "aws_ssm_parameter" "public_subnet_1_id" {
  name = "/${module.workspace.environment}/public-subnet-1/id"
}
data "aws_ssm_parameter" "public_subnet_2_id" {
  name = "/${module.workspace.environment}/public-subnet-2/id"
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################

resource "aws_security_group" "alb_sg" {
  name   = "${module.workspace.organization}-sg-alb-openmetadata-${module.workspace.environment}"
  vpc_id = data.aws_ssm_parameter.vpc_id.value
  tags   = { Name = "alb-openmetadata" }

  lifecycle {
    ignore_changes = [
      name,
    ]
  }
}

# # comentado para nao abrir acesso publico
# resource "aws_security_group_rule" "ingress_alb_sg" {
#   type    = "ingress"
#   from_port = 80
#   to_port = 80
#   protocol = "tcp"
#   cidr_blocks = ["0.0.0.0/0"]
#   security_group_id = aws_security_group.alb_sg.id
# }

#Permitir o acesso da EC2
resource "aws_security_group_rule" "ingress_alb_ec2_sg" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 65535
  protocol                 = "all"
  source_security_group_id = aws_security_group.alb_sg.id
  security_group_id        = data.aws_ssm_parameter.security_group_id.value
}

resource "aws_security_group_rule" "egress_alb_sg" {
  type              = "egress"
  from_port         = 0
  to_port           = 65535
  protocol          = "all"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.alb_sg.id
}

######################################################################################################################
# APLICATION LOAD BALANCE
######################################################################################################################

# aplication load balance
resource "aws_lb" "alb" {
  name               = "${module.workspace.organization}-alb-om-${module.workspace.environment}"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_sg.id]
  subnets            = [data.aws_ssm_parameter.public_subnet_0_id.value, data.aws_ssm_parameter.public_subnet_1_id.value, data.aws_ssm_parameter.public_subnet_2_id.value]

  tags = {
    Environment = "${module.workspace.environment}"
  }
}

# target group alb openmetadata
resource "aws_lb_target_group" "alb_tg_openmetadata" {
  name     = "${module.workspace.organization}-om-alb-${module.workspace.environment}"
  port     = 8585
  protocol = "HTTP"
  vpc_id   = data.aws_ssm_parameter.vpc_id.value
  health_check {
    enabled = true
    path    = "/"
    matcher = "200,302"
  }
}

# target group alb airflow
resource "aws_lb_target_group" "alb_tg_airflow" {
  name     = "${module.workspace.organization}-af-alb-${module.workspace.environment}"
  port     = 8080
  protocol = "HTTP"
  vpc_id   = data.aws_ssm_parameter.vpc_id.value
  health_check {
    enabled = true
    path    = "/"
    matcher = "200,302"
  }
}

# listener OpenMetadata - load balance - recebe toda a solicitacao e envia para o target group
resource "aws_lb_listener" "alb_listener_openmetadata" {
  load_balancer_arn = aws_lb.alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.alb_tg_openmetadata.arn
  }
}

# listener AirFlow - load balance - recebe toda a solicitacao e envia para o target group
resource "aws_lb_listener" "alb_listener_airflow" {
  load_balancer_arn = aws_lb.alb.arn
  port              = "8080"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.alb_tg_airflow.arn
  }
}

# Associa o aplication load balance ao autoscaling group
resource "aws_autoscaling_attachment" "asg_alb_openmetadata" {
  autoscaling_group_name = data.aws_ssm_parameter.ssm_param_name_asg.value
  lb_target_group_arn    = aws_lb_target_group.alb_tg_openmetadata.arn
}
resource "aws_autoscaling_attachment" "asg_alb_airflow" {
  autoscaling_group_name = data.aws_ssm_parameter.ssm_param_name_asg.value
  lb_target_group_arn    = aws_lb_target_group.alb_tg_airflow.arn
}


# Openmetadata Security Group
resource "aws_security_group" "openmetadata_sg" {
  name   = "${module.workspace.organization}-openmetadata-sg-${module.workspace.environment}"
  vpc_id = data.aws_ssm_parameter.vpc_id.value
  tags   = { Name = "${module.workspace.organization}-openmetadata-sg-${module.workspace.environment}" }

  lifecycle {
    ignore_changes = [
      name,
    ]
  }
}

# liberando acesso geral de entrada
resource "aws_security_group_rule" "ingress_openmetadata_sg" {
  type              = "ingress"
  from_port         = 0
  to_port           = 65535
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"] # Permite acesso de qualquer IP
  security_group_id = aws_security_group.openmetadata_sg.id
}

#forma original
# resource "aws_security_group_rule" "ingress_openmetadata_sg" {
#   type                     = "ingress"
#   from_port                = 0
#   to_port                  = 65535
#   protocol                 = "-1"
#   source_security_group_id = aws_security_group.openmetadata_sg.id
#   security_group_id        = aws_security_group.openmetadata_sg.id
# }

resource "aws_security_group_rule" "egress_openmetadata_sg" {
  type              = "egress"
  from_port         = 0
  to_port           = 65535
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.openmetadata_sg.id
}

#######################################################################################################################
# Parameter
#######################################################################################################################
resource "aws_ssm_parameter" "alb-ssm" {
  name  = "/${module.workspace.environment}/openmetadata-alb/id"
  type  = "String"
  value = aws_lb.alb.id
}

resource "aws_ssm_parameter" "sg-alb" {
  name  = "/${module.workspace.environment}/sg-openmetadata-alb/id"
  type  = "String"
  value = aws_security_group.alb_sg.id
}

#OpenMetadata
resource "aws_ssm_parameter" "openmetadata_sg" {
  name  = "/${terraform.workspace}/openmetadata-sg/id"
  value = aws_security_group.openmetadata_sg.id
  type  = "String"
}