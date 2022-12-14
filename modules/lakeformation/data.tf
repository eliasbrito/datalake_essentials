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
data "aws_ssm_parameter" "lakeformation_role_arn"{
    name = "/${module.workspace.environment}/lakeformation-role/arn"
}