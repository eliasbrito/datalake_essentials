#------------------------------------------------------------------------------
# Parameter
#------------------------------------------------------------------------------
data "aws_ssm_parameter" "ssm_param_support_bucket"{
    name = "/${module.workspace.environment}/support-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_curated_bucket"{
    name = "/${module.workspace.environment}/curated-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_cleaned_bucket"{
    name = "/${module.workspace.environment}/cleaned-bucket/arn"
} 

data "aws_ssm_parameter" "ssm_param_support_bucket_name"{
    name = "/${module.workspace.environment}/support-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_cleaned_bucket_name"{
    name = "/${module.workspace.environment}/cleaned-bucket/name"
} 

data "aws_ssm_parameter" "ssm_param_curated_bucket_name"{
    name = "/${module.workspace.environment}/curated-bucket/name"
} 
