#------------------------------------------------------------------------------
# Role and policy raw to cleaned
#------------------------------------------------------------------------------
resource "aws_iam_role" "role_raw_to_cleaned" {
  name               = "${var.project_name}-job-raw-to-cleaned-role-${terraform.workspace}"
  assume_role_policy = jsonencode({
    Version   = "2012-10-17"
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

resource "aws_iam_policy" "policy_raw_to_cleaned" {
  name        = "${var.project_name}-job-raw-to-cleaned-policy-${terraform.workspace}"
  path        = "/"
  description = "Policy to job glue raw to cleaned"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
            "s3:PutObject",
            "s3:GetObject",
            "s3:ListBucketVersions",
            "s3:GetObjectAttributes",
            "s3:ListBucket",
            "s3:GetObjectVersion",
            "s3:DeleteObject"
        ],
        Effect = "Allow",
        Resource = [
            # Construindo os ARNs corretos a partir dos nomes!
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}/*",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}/*",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}/*"
        ]
      },
      {
        Sid    = "KMSAccess" # 🔐 Acesso para ler/gravar arquivos encriptados
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:GenerateDataKey"
        ]
        Resource = [data.aws_ssm_parameter.kms_key_arn.value]
      },
      {
        Effect   = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
         Resource = ["arn:aws:logs:*:*:/aws-glue/*"]
       }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "policy_attachment_raw_to_cleaned" {
  role       = aws_iam_role.role_raw_to_cleaned.name
  policy_arn = "aws_iam_policy.policy_raw_to_cleaned.arn
}

#------------------------------------------------------------------------------
# Role and policy cleaned to curated
#------------------------------------------------------------------------------
resource "aws_iam_role" "role_cleaned_to_curated" {
  name               = "${var.project_name}-job-cleaned-to-curated-role-${terraform.workspace}"
  assume_role_policy = jsonencode({
    Version          = "2012-10-17"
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

resource "aws_iam_policy" "policy_cleaned_to_curated" {
  name        = "${var.project_name}-job-cleaned-to-curated-policy-${terraform.workspace}"
  path        = "/"
  description = "Policy to job glue cleaned to curated"
  policy      = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Effect = "Allow",
        Action = [
            "s3:PutObject",
            "s3:GetObject",
            "s3:ListBucketVersions",
            "s3:GetObjectAttributes",
            "s3:ListBucket",
            "s3:GetObjectVersion",
            "s3:DeleteObject"
        ],
        Resource = [
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}/*",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}/*",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_curated_bucket_name.value}",
            "arn:aws:s3:::${data.aws_ssm_parameter.ssm_param_curated_bucket_name.value}/*"
        ]
      },
      {
        Sid    = "KMSAccess" 
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:GenerateDataKey"
        ]
        Resource = [data.aws_ssm_parameter.kms_key_arn.value]
      },
      {
        Effect   = "Allow",
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
         Resource = ["arn:aws:logs:*:*:/aws-glue/*"]
       }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "policy_attachment_cleaned_to_curated" {
  role       = aws_iam_role.role_cleaned_to_curated.name
  policy_arn = aws_iam_policy.policy_cleaned_to_curated.arn
}


