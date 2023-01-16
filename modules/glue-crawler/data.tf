data "aws_ssm_parameter" "cleaned_bucket_arn"{
    name = "/${module.workspace.environment}/cleaned-bucket/arn"
}
data "aws_ssm_parameter" "curated_bucket_arn"{
    name = "/${module.workspace.environment}/curated-bucket/arn"
}
data "aws_ssm_parameter" "cleaned_bucket_name"{
    name = "/${module.workspace.environment}/cleaned-bucket/name"
}
data "aws_ssm_parameter" "curated_bucket_name"{
    name = "/${module.workspace.environment}/curated-bucket/name"
} 