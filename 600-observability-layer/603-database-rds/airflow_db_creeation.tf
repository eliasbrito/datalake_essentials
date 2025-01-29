######################################################################################################################
# DB CREATION / ECR / DOCKERFILE / PYTHON CODE
######################################################################################################################

############### ECR ###############
resource "aws_ecr_repository" "aws_ecr_db_creation_repository" {
  name = "${module.workspace.organization}-${var.ecr_db_creation_repository_name}-${module.workspace.environment}"

  image_scanning_configuration {
    scan_on_push = true
  }
}


############### GENERATE UUID HASH ###############
resource "random_string" "generate_uuid_hash" {
  length    = 7
  min_lower = 7
  special   = false
  lower     = true

  keepers = {
    time = timestamp()
  }
}
############### IMG BUILD ###############
resource "null_resource" "build_ecr_db_creation_image" {
  depends_on = [aws_ecr_repository.aws_ecr_db_creation_repository, random_string.generate_uuid_hash]
  provisioner "local-exec" {
    command = "bash build_creation.sh ${module.workspace.environment} ${module.workspace.organization} ${var.ecr_db_creation_repository_name} ${aws_ecr_repository.aws_ecr_db_creation_repository.repository_url} ${var.aws_region} ${random_string.generate_uuid_hash.result}"
  }
  triggers = {
    time = timestamp()
  }
}

######################################################################################################################
# DB CREATION / LAMBDA
######################################################################################################################

############### LAMBDA FUNCTION ###############
resource "aws_lambda_function" "create_database" {
  depends_on    = [null_resource.build_ecr_db_creation_image, random_string.generate_uuid_hash]
  function_name = "${module.workspace.organization}-${var.ecr_db_creation_repository_name}-${module.workspace.environment}"
  description   = "Lambda to create openmetadata airflow database"
  timeout       = 60  # seconds
  memory_size   = 512 # MB
  image_uri     = "${aws_ecr_repository.aws_ecr_db_creation_repository.repository_url}:${random_string.generate_uuid_hash.result}"
  package_type  = "Image"
  role          = aws_iam_role.lambda_dbcreate_role.arn

# desabilitada a vpc para forçar o acesso externo.
  # vpc_config {
  #   subnet_ids         = [data.aws_ssm_parameter.private_subnet_0_id.value, data.aws_ssm_parameter.private_subnet_1_id.value, data.aws_ssm_parameter.private_subnet_2_id.value]
  #   #subnet_ids         = [data.aws_ssm_parameter.public_subnet_0_id.value, data.aws_ssm_parameter.public_subnet_1_id.value, data.aws_ssm_parameter.public_subnet_2_id.value]
  #   security_group_ids = [data.aws_ssm_parameter.security_group_id.value]
  # }

  environment {
    variables = {
      REGION      = "${var.aws_region}"
      RDS_SECRETS = data.aws_ssm_parameter.rds_secret_version_arn.value
      HOST        = aws_db_instance.openmetadata_postgresql.endpoint
      # O parametro abaixo deve ser descomentado caso use cluster. O acima deve ser comentado neste caso.
      #HOST        = aws_rds_cluster.openmetadata_postgresql.endpoint
    }
  }
}

######################################################################################################################
# DB CREATION / LAMBDA ROLE
######################################################################################################################
############### ROLE ###############
resource "aws_iam_role" "lambda_dbcreate_role" {
  name = "${module.workspace.organization}-${var.ecr_db_creation_repository_name}-${module.workspace.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      },
    ]
  })
}

############### POLICY ###############
resource "aws_iam_policy" "lambda_rds_policy" {
  name   = "${module.workspace.organization}-${var.ecr_db_creation_repository_name}-${module.workspace.environment}"
  policy = <<EOT
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action":  [
        "ec2:DescribeNetworkInterfaces",
        "ec2:CreateNetworkInterface",
        "ec2:AttachNetworkInterface",
        "ec2:DeleteNetworkInterface"
    ],
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action":  [
        "secretsmanager:GetSecretValue"
      ],
      "Resource": "${data.aws_ssm_parameter.rds_secret_version_arn.value}"
    }
  ]
}
EOT
}

############### POLICY ATTACHMENT TO ROLE ###############
resource "aws_iam_policy_attachment" "db_create_policy_attach" {
  name       = "${module.workspace.organization}-${var.ecr_db_creation_repository_name}-lambda-policy-attach-${module.workspace.environment}"
  roles      = [aws_iam_role.lambda_dbcreate_role.name]
  policy_arn = aws_iam_policy.lambda_rds_policy.arn
}

resource "aws_lambda_invocation" "invoke_create_database" {
  function_name = aws_lambda_function.create_database.function_name

  # Enviar um payload vazio ou um objeto JSON vazio
  input = jsonencode({}) # Pode ser um JSON vazio, se não precisar de dados

  # Força executar a cada apply
  triggers = {
    time = timestamp()
  }
}
