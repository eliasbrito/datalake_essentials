# ######################################################################################################################
# # Module - Quicksight
# ######################################################################################################################
module "quicksight" {
  source                   = "../../modules/quicksight"  
  support_bucket_prefix    = "${var.bucket_support}" #"${data.aws_ssm_parameter.ssm_param_support_bucket.value}"
  athena_output            = "${var.athena_output}"  
  athena_workgroup_name    = "${var.athena_workgroup_name}" 
  group_prefix             = "${var.group_prefix}" 
  member_name              = "${var.member_name}" 
}

module "workspace" {
  source         = "../../modules/workspace"
  workspace_name = terraform.workspace
   
}