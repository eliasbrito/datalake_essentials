######################################################################################################################
# DATA INPUT CONFIGURATION
######################################################################################################################

######################################################################################################################
# RESOURCE CONFIGURATION
######################################################################################################################
resource "aws_sns_topic" "stepfunction_error_catch" {
    name  = "${module.workspace.organization}-stepfunction-error-catch-topic-${module.workspace.environment}"
}

resource "aws_sns_topic_subscription" "stepfunction_error_catch_subscription_target" {
    topic_arn = aws_sns_topic.stepfunction_error_catch.arn
    protocol = "email"
    endpoint = var.stepfunction_error_catch_email_receiver_address
}

######################################################################################################################
# PARAMETER STORE OUTPUTS
######################################################################################################################
resource "aws_ssm_parameter" "stepfunction_error_catch_param" {
    name = "/${module.workspace.environment}/stepfunction-error-catch-topic/arn"
    value = aws_sns_topic.stepfunction_error_catch.arn
    type = "String"
    description = "SSM Parameter store for stepfunction-error-catch sns topic"
}