module "workspace" {
    source         = "../../modules/workspace"
    workspace_name = terraform.workspace
}
data "aws_ssm_parameter" "ssm_param_support_bucket_name"{
    name = "/${module.workspace.environment}/support-bucket/name"
} 