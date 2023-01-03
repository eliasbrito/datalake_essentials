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
data "aws_ssm_parameter" "cleaned_crawler_role_arn"{
    name = "/${module.workspace.environment}/cleaned-crawler-role/arn"
}
data "aws_ssm_parameter" "curated_crawler_role_arn"{
    name = "/${module.workspace.environment}/curated-crawler-role/arn"
}
data "aws_ssm_parameter" "job_raw_to_cleaned_role_arn"{
    name = "/${module.workspace.environment}/job_raw_to_cleaned-role/arn"
}
data "aws_ssm_parameter" "job_cleaned_to_curated_role_arn"{
    name = "/${module.workspace.environment}/job_cleaned_to_curated-role/arn"
}
data "aws_ssm_parameter" "quicksight_role_arn"{
    name = "/${module.workspace.environment}/quicksight-role/arn"
}
data "aws_ssm_parameter" "cleaned_table_name"{
    name = "/${module.workspace.environment}/cleaned-table/name"
}
data "aws_ssm_parameter" "cleaned_database_name"{
    name = "/${module.workspace.environment}/cleaned-database/name"
}
data "aws_ssm_parameter" "curated_table_name"{
    name = "/${module.workspace.environment}/curated-table/name"
}
data "aws_ssm_parameter" "curated_database_name"{
    name = "/${module.workspace.environment}/curated-database/name"
}