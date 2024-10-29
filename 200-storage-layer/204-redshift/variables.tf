######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "redshift_cluster_identitfier" {
  description = "The string that identifies the cluster of the redshift."
  type        = string
  default     = "redshift"
}

variable "redshift_cluster_node_type" {
  type = string
}

variable "redshift_cluster_number_of_nodes" {
  type = string
}

variable "redshift_database_name" {
  description = "The string that identifies the name of the database."
  type        = string
  default     = "database"
}

variable "availability_zone_relocation_enabled" {
  description = "If true, the cluster can be relocated to another availabity zone, either automatically by AWS or when requested. Default is false. Available for use on clusters from the RA3 instance family"
  type        = bool
  default     = false
}

variable "availability_zone" {
  description = "The EC2 Availability Zone (AZ) in which you want Amazon Redshift to provision the cluster. Can only be changed if availability_zone_relocation_enabled is true"
  type        = string
  default     = null
}