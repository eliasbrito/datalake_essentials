#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "lakeformation_role" {
  description = "Lakeformation Service Role Name"
  type        = string
  default     = "AWSServiceRoleForLakeFormationDataAccess"
}