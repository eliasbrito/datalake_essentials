#############################################
# WORKSPACE
#############################################
module "workspace" {
    source         = "../workspace"
    workspace_name = terraform.workspace
}
#############################################
# RESOURCES
#############################################


# ATHENA WORKGROUP

resource "aws_athena_workgroup" "work_group_datalake_template" {
  name = "${var.organization_prefix}-${var.athena_workgroup_name}-${module.workspace.environment}"
  force_destroy = true
  configuration {
    enforce_workgroup_configuration    = true
    publish_cloudwatch_metrics_enabled = true
    
    result_configuration {
      
      output_location = "s3://${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}/${var.athena_output}"
    }
    
  }
  
}

# QUICKSIGHT GROUPS
resource "aws_quicksight_group" "quicksight_groups" {
  count      = length(var.group_prefix)
  group_name = "${var.group_prefix[count.index]}-${var.organization_prefix}-${module.workspace.environment}"
}

# QUICKSIGHT MEMBERS GROUP
resource "aws_quicksight_group_membership" "quicksight_members_group" {
  count       = length(var.member_name)
  group_name  = "${var.member_name[count.index].group}-${var.organization_prefix}-${module.workspace.environment}"
  member_name = "${var.member_name[count.index].username}"
  depends_on = [
    aws_quicksight_group.quicksight_groups
  ]
  
}

# QUICKSIGHT DATA SOURCE
resource "aws_quicksight_data_source" "data_source_quicksight" {
  data_source_id = "002939123w221772"
  name           = "${var.organization_prefix}-quicksight-${module.workspace.environment}"
  count = length(var.member_name)
  parameters {
    athena {
      work_group = aws_athena_workgroup.work_group_datalake_template.name
    }
   
  }

  permission { 
      
      actions   = "${var.permissions_datasource}"    
      principal = "arn:aws:quicksight:${var.aws_region}:${var.account_id}:user/default/${var.member_name[count.index].username}"
    }

  type = "ATHENA"
}

# QUICKSIGHT DATASET
resource "awscc_quicksight_data_set" "datalake_template_dataset" {
  name = "${var.organization_prefix}-dataset-${module.workspace.environment}"
  aws_account_id = "${var.account_id}"
  data_set_id = "lksdasd0-21312sdal-2131lsl"
  import_mode = "SPICE"
  count = length(var.member_name)
  permissions = [
      {
        
        actions   = "${var.permissions_dataset}" 
        principal = "arn:aws:quicksight:${var.aws_region}:${var.account_id}:user/default/${var.member_name[count.index].username}"
      },
        ] 
  physical_table_map = {
    athena = {
      relational_table = {
        data_source_arn = aws_quicksight_data_source.data_source_quicksight[count.index].arn
        name = "${var.athena_table}"
        catalog = "${var.aws_data_catalog}"
        schema  = data.aws_ssm_parameter.curated_crawler_name.value
        input_columns = "${var.table_schema_dataset}"

    }
   }
  }
}
