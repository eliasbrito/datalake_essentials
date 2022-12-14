data "aws_ssm_parameter" "logging_bucket_arn"{
    name = "/${module.workspace.environment}/logging-bucket/arn"
}
data "aws_ssm_parameter" "support_bucket_arn"{
    name = "/${module.workspace.environment}/support-bucket/arn"
}
data "aws_ssm_parameter" "raw_bucket_arn"{
    name = "/${module.workspace.environment}/raw-bucket/arn"
}
data "aws_ssm_parameter" "cleaned_bucket_arn"{
    name = "/${module.workspace.environment}/cleaned-bucket/arn"
}
data "aws_ssm_parameter" "curated_bucket_arn"{
    name = "/${module.workspace.environment}/curated-bucket/arn"
}