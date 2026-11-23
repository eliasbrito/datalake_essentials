######################################################################################################################
# IAM CONFIGURATION
######################################################################################################################
resource "aws_iam_role" "redshift_iam_role" {
  name = "${module.workspace.organization}-redshift-cluster-role-${module.workspace.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "redshift.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy" "redshift_policy" {
  name        = "${module.workspace.organization}-redshift-cluster-policy-${module.workspace.environment}"
  path        = "/"
  description = "The ${module.workspace.organization} redshift cluster role policy."
  policy      = <<EOT
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Action": [
                "redshift:*",
                "ec2:DescribeAccountAttributes",
                "ec2:DescribeAddresses",
                "ec2:DescribeAvailabilityZones",
                "ec2:DescribeSecurityGroups",
                "ec2:DescribeSubnets",
                "ec2:DescribeVpcs",
                "ec2:DescribeInternetGateways",
                "sns:CreateTopic",
                "sns:Get*",
                "sns:List*",
                "cloudwatch:Describe*",
                "cloudwatch:Get*",
                "cloudwatch:List*",
                "cloudwatch:PutMetricAlarm",
                "cloudwatch:EnableAlarmActions",
                "cloudwatch:DisableAlarmActions",
                "tag:GetResources",
                "tag:UntagResources",
                "tag:GetTagValues",
                "tag:GetTagKeys",
                "tag:TagResources"
            ],
            "Effect": "Allow",
            "Resource": "*"
        },
        {
            "Effect": "Allow",
            "Action": "iam:CreateServiceLinkedRole",
            "Resource": "arn:aws:iam::*:role/aws-service-role/redshift.amazonaws.com/AWSServiceRoleForRedshift",
            "Condition": {
                "StringLike": {
                    "iam:AWSServiceName": "redshift.amazonaws.com"
                }
            }
        },
        {
            "Sid": "DataAPIPermissions",
            "Action": [
                "redshift-data:ExecuteStatement",
                "redshift-data:CancelStatement",
                "redshift-data:ListStatements",
                "redshift-data:GetStatementResult",
                "redshift-data:DescribeStatement",
                "redshift-data:ListDatabases",
                "redshift-data:ListSchemas",
                "redshift-data:ListTables",
                "redshift-data:DescribeTable"
            ],
            "Effect": "Allow",
            "Resource": "*"
        },
        {
            "Sid": "SecretsManagerListPermissions",
            "Action": [
                "secretsmanager:ListSecrets"
            ],
            "Effect": "Allow",
            "Resource": "*"
        },
        {
            "Sid": "SecretsManagerCreateGetPutPermissions",
            "Action": [
                "secretsmanager:CreateSecret",
                "secretsmanager:GetSecretValue",
                "secretsmanager:TagResource"
            ],
            "Effect": "Allow",
            "Resource": "*",
            "Condition": {
                "StringLike": {
                    "secretsmanager:ResourceTag/RedshiftDataFullAccess": "*"
                }
            }
        },
        {
            "Action": [
                "s3:GetObject",
                "s3:ListBucket",
                "s3:PutObject",
                "s3:DeleteObject"
            ],
            "Effect": "Allow",
            "Resource": [
                "${data.aws_ssm_parameter.refined_bucket_arn.value}",
                "${data.aws_ssm_parameter.refined_bucket_arn.value}/*",
                "*"
            ]
        }
    ]
}
EOT
}

resource "aws_iam_role_policy_attachment" "redshift_policy_attachment" {
  role       = aws_iam_role.redshift_iam_role.name
  policy_arn = aws_iam_policy.redshift_policy.arn
}

######################################################################################################################
# DATA OUTPUT CONFIGURATION
######################################################################################################################
resource "aws_ssm_parameter" "redshift_role" {
  name  = "/${module.workspace.environment}/redshift-role/arn"
  type  = "String"
  value = aws_iam_role.redshift_iam_role.arn
}

# ######################################################################################################################
# # IAM CONFIGURATION SCHEDULE REDSHIFT
# ######################################################################################################################
data "aws_iam_policy_document" "assume_role_schedule_redshift" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["scheduler.redshift.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "schedule_redshift" {
  name               = "${module.workspace.organization}-redshift-cluster-schedule-role-${module.workspace.environment}"
  assume_role_policy = data.aws_iam_policy_document.assume_role_schedule_redshift.json
}

data "aws_iam_policy_document" "schedule_redshift_policy" {
  statement {
    effect = "Allow"

    actions = [
      "redshift:PauseCluster",
      "redshift:ResumeCluster",
      "redshift:ResizeCluster",
    ]

    resources = [data.aws_ssm_parameter.redshift_cluster_arn.value]
  }
}

resource "aws_iam_policy" "schedule_redshift_policy" {
  name   = "${module.workspace.organization}-redshift-cluster-schedule-policy-${module.workspace.environment}"
  policy = data.aws_iam_policy_document.schedule_redshift_policy.json
}

resource "aws_iam_role_policy_attachment" "schedule_redshift" {
  policy_arn = aws_iam_policy.schedule_redshift_policy.arn
  role       = aws_iam_role.schedule_redshift.name
}