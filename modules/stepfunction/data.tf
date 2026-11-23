data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "ssm_param_job_cleaned_to_curated_name"{
    name = "/${terraform.workspace}/job-cleaned-to-curated/name"
}

data "aws_ssm_parameter" "ssm_param_job_raw_to_cleaned_name"{
    name = "/${terraform.workspace}/job-raw-to-cleaned/name"
}

data "aws_ssm_parameter" "ssm_param_cleaned_crawler_arn"{
    name = "/${terraform.workspace}/cleaned-crawler/arn"
}

data "aws_ssm_parameter" "ssm_param_cleaned_crawler_name"{
    name = "/${terraform.workspace}/cleaned-crawler/name"
}

data "aws_ssm_parameter" "ssm_param_curated_crawler_arn"{
    name = "/${terraform.workspace}/curated-crawler/arn"
}

data "aws_ssm_parameter" "ssm_param_curated_crawler_name"{
    name = "/${terraform.workspace}/curated-crawler/name"
}