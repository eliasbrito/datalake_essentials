#------------------------------------------------------------------------------
# Parameter
#------------------------------------------------------------------------------
data "aws_ssm_parameter" "ssm_param_support_bucket"{
    name = "/${module.workspace.environment}/support-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_raw_bucket"{
    name = "/${module.workspace.environment}/raw-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_cleaned_bucket"{
    name = "/${module.workspace.environment}/cleaned-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_support_bucket_name"{
    name = "/${module.workspace.environment}/support-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_raw_bucket_name"{
    name = "/${module.workspace.environment}/raw-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_cleaned_bucket_name"{
    name = "/${module.workspace.environment}/cleaned-bucket/name"
} 
