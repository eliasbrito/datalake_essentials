# ######################################################################################################################
# # THE MODULE BLOCK 
# ######################################################################################################################
module "workspace" {
    source         = "../workspace"
    workspace_name = terraform.workspace
}
# ######################################################################################################################
# # THE DATA SOURCE BLOCK 
# ######################################################################################################################
data "aws_caller_identity" "current" {}
# ######################################################################################################################
# # DATABASES
# ######################################################################################################################
resource "aws_glue_catalog_database" "cleaned_database" {
  name = "${var.cleaned_crawler_database}_${module.workspace.environment}"
}
resource "aws_glue_catalog_database" "curated_database" {
  name = "${var.curated_crawler_database}_${module.workspace.environment}"
}

# ######################################################################################################################
# # CLEANED CRAWLER
# ######################################################################################################################
resource "aws_iam_role" "cleaned_crawler_role" {
  name = "${var.cleaned_crawler_name}_role_${module.workspace.environment}"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "glue.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "cleaned_crawler_policy_attachment" {
  role       = aws_iam_role.cleaned_crawler_role.name
  policy_arn = aws_iam_policy.cleaned_crawler_policy.arn
}

resource "aws_glue_crawler" "cleaned_crawler" {
  database_name = aws_glue_catalog_database.cleaned_database.name
  name          = "${var.cleaned_crawler_name}_${module.workspace.environment}"
  role          = aws_iam_role.cleaned_crawler_role.name
  table_prefix  = var.cleaned_crawler_table_prefix

  dynamic "s3_target" {
     for_each = var.cleaned_crawler_targets
    content {
      path = "s3://${data.aws_ssm_parameter.cleaned_bucket_name.value}/${s3_target.value}"
    }
  }
}

resource "aws_ssm_parameter" "cleaned_crawler_arn" {
  name  = "/${module.workspace.environment}/cleaned-crawler/arn"
  type  = "String"
  value = aws_glue_crawler.cleaned_crawler.arn
}
resource "aws_ssm_parameter" "cleaned_crawler_name" {
  name  = "/${module.workspace.environment}/cleaned-crawler/name"
  type  = "String"
  value = aws_glue_crawler.cleaned_crawler.name
}


# ######################################################################################################################
# # CURATED CRAWLER
# ######################################################################################################################

resource "aws_iam_role" "curated_crawler_role" {
  name = "${var.curated_crawler_name}_role_${module.workspace.environment}"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "glue.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "curated_crawler_policy_attachment" {
  role       = aws_iam_role.curated_crawler_role.name
  policy_arn = aws_iam_policy.curated_crawler_policy.arn
}

resource "aws_glue_crawler" "curated_crawler" {
  database_name = aws_glue_catalog_database.curated_database.name
  name          = "${var.curated_crawler_name}_${module.workspace.environment}"
  role          = aws_iam_role.curated_crawler_role.name
  table_prefix  = var.curated_crawler_table_prefix

  dynamic "s3_target" {
     for_each = var.curated_crawler_targets
    content {
      path = "s3://${data.aws_ssm_parameter.curated_bucket_name.value}/${s3_target.value}"
    }
  }
}

resource "aws_ssm_parameter" "curated_crawler_arn" {
  name  = "/${module.workspace.environment}/curated-crawler/arn"
  type  = "String"
  value = aws_glue_crawler.curated_crawler.arn
}
resource "aws_ssm_parameter" "curated_crawler_name" {
  name  = "/${module.workspace.environment}/curated-crawler/name"
  type  = "String"
  value = aws_glue_crawler.curated_crawler.name
}