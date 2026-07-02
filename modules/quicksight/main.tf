################################################################################
# ATHENA WORKGROUP
################################################################################

resource "aws_athena_workgroup" "work_group_datalake_template" {
  name          = "${var.athena_workgroup_name}-${terraform.workspace}"
  force_destroy = true
  
  configuration {
    enforce_workgroup_configuration    = true
    publish_cloudwatch_metrics_enabled = true
    
    result_configuration {
      output_location = "s3://${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}/${var.athena_output}-${var.aws_region}-${var.account_id}"
    }
  }
}

################################################################################
# QUICKSIGHT GROUPS & MEMBERSHIP
################################################################################

resource "aws_quicksight_group" "quicksight_groups" {
  count      = length(var.group_prefix)  
  group_name = "${var.group_prefix[count.index]}-${terraform.workspace}"
}

resource "aws_quicksight_group_membership" "quicksight_members_group" {
  count       = length(var.member_name)  
  group_name  = "${var.member_name[count.index].group}-${terraform.workspace}"
  member_name = var.member_name[count.index].username
  
  depends_on = [
    aws_quicksight_group.quicksight_groups
  ]
}

################################################################################
# QUICKSIGHT DATA SOURCE
################################################################################

resource "random_id" "random_datasource"{  
  byte_length = 8
}

resource "aws_quicksight_data_source" "data_source_quicksight"{
  data_source_id = random_id.random_datasource.dec
  name           = "datasource_${var.project_name}_${terraform.workspace}"   
  type           = "ATHENA"

  parameters {
    athena {
      work_group = aws_athena_workgroup.work_group_datalake_template.name
    }
  }

  permission { 
    actions   = var.permissions_datasource 
    principal = aws_quicksight_group.quicksight_groups[0].arn
  }
}

################################################################################
# QUICKSIGHT DATASET
################################################################################

resource "random_id" "random"{
  count       = length(var.athena_table)
  byte_length = 8
}

resource "awscc_quicksight_data_set" "quicksight_dataset" {
  count          = length(var.athena_table)
  
  name           = "dataset_${var.athena_table[count.index]}_${terraform.workspace}"  
  aws_account_id = var.account_id
  data_set_id    = random_id.random[count.index].dec
  import_mode    = "DIRECT_QUERY"  
  
  depends_on = [
    aws_quicksight_data_source.data_source_quicksight
  ]

  permissions = [
    {        
      actions   = var.permissions_dataset 
      principal = aws_quicksight_group.quicksight_groups[0].arn
    }
  ] 

  physical_table_map = {
    athena = {
      relational_table = {
        data_source_arn = aws_quicksight_data_source.data_source_quicksight.arn
        name            = var.athena_table[count.index]
        catalog         = var.aws_data_catalog # Certifique-se de que esta variável exista no seu variables.tf
        schema          = data.aws_ssm_parameter.curated_database_name.value
        input_columns   = var.table_schema_dataset[count.index]
      }
    }
  }
}