######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_ssm_parameter" "refined_bucket_arn" {
  name            = "/${module.workspace.environment}/refined-bucket/arn"
  with_decryption = true
}

data "aws_ssm_parameter" "redshift_cluster_identifier" {
  name            = "/${module.workspace.environment}/redshift-cluster/identifier"
  with_decryption = true
}

data "aws_ssm_parameter" "redshift_cluster_arn" {
  name            = "/${module.workspace.environment}/redshift-cluster/arn"
  with_decryption = true
}

#######################################################################################################################
# ROLE REDSHIFT
#######################################################################################################################
resource "aws_redshift_cluster_iam_roles" "redshift_role" {
  cluster_identifier = data.aws_ssm_parameter.redshift_cluster_identifier.value
  iam_role_arns      = [aws_iam_role.redshift_iam_role.arn]
  depends_on         = [time_sleep.wait_for_policy_role_attachment]
}

resource "time_sleep" "wait_for_policy_role_attachment" {
  create_duration = "50s"

  depends_on = [aws_iam_role_policy_attachment.redshift_policy_attachment]
}

#######################################################################################################################
# REDSHIFT SCHEDULE
#######################################################################################################################
resource "aws_redshift_scheduled_action" "resume_day" {
  name     = "${module.workspace.organization}-redshift-cluster-schedule-resume-day-${module.workspace.environment}"
  schedule = "cron(30 11 ? * 1-5 *)"
  iam_role = aws_iam_role.schedule_redshift.arn

  target_action {
    resume_cluster {
      cluster_identifier = data.aws_ssm_parameter.redshift_cluster_identifier.value
    }
  }
}

resource "aws_redshift_scheduled_action" "pause_day" {
  name     = "${module.workspace.organization}-redshift-cluster-schedule-pause-day-${module.workspace.environment}"
  schedule = "cron(30 21 ? * 1-5 *)"
  iam_role = aws_iam_role.schedule_redshift.arn

  target_action {
    pause_cluster {
      cluster_identifier = data.aws_ssm_parameter.redshift_cluster_identifier.value
    }
  }
}

resource "aws_redshift_scheduled_action" "resume_night" {
  name     = "${module.workspace.organization}-redshift-cluster-schedule-resume-night-${module.workspace.environment}"
  schedule = "cron(30 5 * * ? *)"
  iam_role = aws_iam_role.schedule_redshift.arn

  target_action {
    resume_cluster {
      cluster_identifier = data.aws_ssm_parameter.redshift_cluster_identifier.value
    }
  }
}

resource "aws_redshift_scheduled_action" "pause_night" {
  name     = "${module.workspace.organization}-redshift-cluster-schedule-pause-night-${module.workspace.environment}"
  schedule = "cron(0 8 * * ? *)"
  iam_role = aws_iam_role.schedule_redshift.arn

  target_action {
    pause_cluster {
      cluster_identifier = data.aws_ssm_parameter.redshift_cluster_identifier.value
    }
  }
}