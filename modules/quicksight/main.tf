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
resource "aws_athena_workgroup" "work_group_datalake_template" {
  name = "${var.organization_prefix}-${var.athena_workgroup_name}-${module.workspace.environment}"
  force_destroy = true
  configuration {
    enforce_workgroup_configuration    = true
    publish_cloudwatch_metrics_enabled = true
    
    result_configuration {
      
      output_location = "s3://${var.support_bucket_prefix}/${var.athena_output}"
    }
    
  }
  
}

resource "aws_quicksight_data_source" "data_source_quicksight" {
  data_source_id = "example-id"
  name           = "${var.organization_prefix}-athena-${module.workspace.environment}"

  parameters {
    athena {
      work_group = aws_athena_workgroup.work_group_datalake_template.name
    }
  }
  
  type = "ATHENA"
}

resource "aws_quicksight_group" "quicksight_group_datalake_template" {
  count      = length(var.group_prefix)
  group_name = "${var.group_prefix[count.index]}-${var.organization_prefix}-${module.workspace.environment}"
}

resource "aws_quicksight_group_membership" "quicksight_members_datalake_template" {
  count       = length(var.member_name)
  group_name  = "${var.member_name[count.index].group}-${var.organization_prefix}-${module.workspace.environment}"
  member_name = "${var.member_name[count.index].e-mail}"
  
}
