######################################################################################################################
# ROLE AND POLICY SCHEDULE
######################################################################################################################
resource "aws_iam_role" "eventbridge_role" {
  name = "${module.workspace.organization}-eventbridge-role-${module.workspace.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "scheduler.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy" "iam_policy_for_eventbridge" {
  name        = "${module.workspace.organization}-data-lake-eventbridge-policy-${module.workspace.environment}"
  description = "Policy for eventbridge rule start step function workflow"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        "Effect" : "Allow",
        "Action" : [
          "states:StartExecution"
        ],
        "Resource" : "${data.aws_ssm_parameter.state_machine.value}"
        }, {
        "Effect" : "Allow",
        "Action" : [
          "events:PutRule",
          "events:PutTargets"
        ],
        "Resource" : "*"
      }
    ]
  })
}

resource "aws_iam_policy_attachment" "iam_attach_policy_for_eventbridge" {
  name = "${module.workspace.organization}-eventbridge-policy-attachment-${module.workspace.environment}"
  roles = [
    aws_iam_role.eventbridge_role.name
  ]
  policy_arn = aws_iam_policy.iam_policy_for_eventbridge.arn
}