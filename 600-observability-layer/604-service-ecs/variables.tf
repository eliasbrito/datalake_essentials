#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "prefix" {
  type    = string
  default = "openmetadata"
}

variable "instance_type" {
  description = "Cluster instance type"
  type        = string
  default     = "t2.xlarge"
}

variable "ami" {
  description = "AMI used to create instances"
  type        = string
  default     = "amzn2-ami-ecs-hvm-2.0.202*-x86_64-ebs"
}

variable "exist_nat_gateway" {
  description = "There is nat gateway in the account?"
  type        = string
  default     = "yes" # if account have NAT Gateway, set to "yes"
}

variable "asg_min_size" {
  description = "Auto scaling group min size"
  type        = number
  default     = 1
}

variable "asg_max_size" {
  description = "Auto scaling group max size"
  type        = number
  default     = 1
}

variable "asg_desired_capacity" {
  description = "Auto scaling group desired size"
  type        = number
  default     = 1
}