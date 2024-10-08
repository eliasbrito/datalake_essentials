######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################
data "aws_caller_identity" "current" {}

data "aws_ssm_parameter" "state_machine" {
    name            = "/${module.workspace.environment}/step-function/arn"
    with_decryption = true
}

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
resource "aws_scheduler_schedule" "event_rule" {
    name                         = "${module.workspace.organization}-${var.schedule_name}-${module.workspace.environment}"
    description                  = "Starts executing the StepFunctions once a day"
    schedule_expression          = "${var.schedule_expression}"
    schedule_expression_timezone = "${var.schedule_expression_timezone}"
    state                        = "ENABLED"

    flexible_time_window {
        mode = "OFF"
    }

    target {
        arn      = "${data.aws_ssm_parameter.state_machine.value}"
        role_arn = "${aws_iam_role.eventbridge_role.arn}"

        input = jsonencode({
        })
    }
}

