################################################################################
# DATA INPUT CONFIGURATION (Leitura da Fundação e dos Buckets S3)
################################################################################

data "aws_ssm_parameter" "kms_key_arn" {
  name = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "cleaned_bucket_arn" {
  name = "/${terraform.workspace}/cleaned-zone-bucket/arn"
}

data "aws_ssm_parameter" "cleaned_bucket_name" {
  name = "/${terraform.workspace}/cleaned-zone-bucket/name"
}

data "aws_ssm_parameter" "curated_bucket_arn" {
  name = "/${terraform.workspace}/curated-zone-bucket/arn"
}

data "aws_ssm_parameter" "curated_bucket_name" {
  name = "/${terraform.workspace}/curated-zone-bucket/name"
}

################################################################################
# CLEANED CRAWLER ROLE E POLÍTICAS (Privilégio Mínimo — Somente Leitura)
################################################################################

resource "aws_iam_role" "cleaned_crawler_role" {
  name = "crawler-${var.project_name}-${var.cleaned_crawler_name}-role-${terraform.workspace}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "glue.amazonaws.com"
        }
      }
    ]
  })
}

# Anexa a política oficial da AWS com as permissões básicas de operação do Glue
resource "aws_iam_role_policy_attachment" "cleaned_crawler_glue_service" {
  role       = aws_iam_role.cleaned_crawler_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"
}

# Política cirúrgica: autoriza apenas leitura no bucket Cleaned e abertura da chave KMS
resource "aws_iam_policy" "cleaned_crawler_policy" {
  name        = "crawler-${var.project_name}-${var.cleaned_crawler_name}-policy-${terraform.workspace}"
  path        = "/"
  description = "Política de acesso somente leitura do Glue Crawler ao bucket Cleaned e chave KMS do projeto ${var.project_name}"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3CleanedReadOnly"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          data.aws_ssm_parameter.cleaned_bucket_arn.value,
          "${data.aws_ssm_parameter.cleaned_bucket_arn.value}/*"
        ]
      },
      {
        Sid    = "KMSDecryptAccess"
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:DescribeKey"
        ]
        Resource = [data.aws_ssm_parameter.kms_key_arn.value]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "cleaned_crawler_policy_attachment" {
  role       = aws_iam_role.cleaned_crawler_role.name
  policy_arn = aws_iam_policy.cleaned_crawler_policy.arn
}

################################################################################
# CURATED CRAWLER ROLE E POLÍTICAS (Privilégio Mínimo — Somente Leitura)
################################################################################

resource "aws_iam_role" "curated_crawler_role" {
  name = "crawler-${var.project_name}-${var.curated_crawler_name}-role-${terraform.workspace}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "glue.amazonaws.com"
        }
      }
    ]
  })
}

# Anexa a política oficial da AWS com as permissões básicas de operação do Glue
resource "aws_iam_role_policy_attachment" "curated_crawler_glue_service" {
  role       = aws_iam_role.curated_crawler_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"
}

# Política cirúrgica: autoriza apenas leitura no bucket Curated e abertura da chave KMS
resource "aws_iam_policy" "curated_crawler_policy" {
  name        = "crawler-${var.project_name}-${var.curated_crawler_name}-policy-${terraform.workspace}"
  path        = "/"
  description = "Política de acesso somente leitura do Glue Crawler ao bucket Curated e chave KMS do projeto ${var.project_name}"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "S3CuratedReadOnly"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          data.aws_ssm_parameter.curated_bucket_arn.value,
          "${data.aws_ssm_parameter.curated_bucket_arn.value}/*"
        ]
      },
      {
        Sid    = "KMSDecryptAccess"
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:DescribeKey"
        ]
        Resource = [data.aws_ssm_parameter.kms_key_arn.value]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "curated_crawler_policy_attachment" {
  role       = aws_iam_role.curated_crawler_role.name
  policy_arn = aws_iam_policy.curated_crawler_policy.arn
}

################################################################################
# GLUE DATABASES E CRAWLERS 
################################################################################

module "cleaned_crawler" {
  source = "../../modules/glue-crawler"

  project_name          = var.project_name
  bucket_name           = data.aws_ssm_parameter.cleaned_bucket_name.value
  crawler_database_name = var.cleaned_crawler_database_name
  crawler_name          = var.cleaned_crawler_name
  crawler_role          = aws_iam_role.cleaned_crawler_role.arn
  crawler_table_prefix  = var.cleaned_crawler_table_prefix
}

module "curated_crawler" {
  source = "../../modules/glue-crawler"

  project_name          = var.project_name
  bucket_name           = data.aws_ssm_parameter.curated_bucket_name.value
  crawler_database_name = var.curated_crawler_database_name
  crawler_name          = var.curated_crawler_name
  crawler_role          = aws_iam_role.curated_crawler_role.arn
  crawler_table_prefix  = var.curated_crawler_table_prefix
}

################################################################################
# PARAMETER STORE OUTPUTS (Publicação no Mural Central)
################################################################################

resource "aws_ssm_parameter" "cleaned_crawler_name" {
  name      = "/${terraform.workspace}/cleaned-crawler/name"
  type      = "String"
  overwrite = true
  value     = module.cleaned_crawler.crawler_name
}

resource "aws_ssm_parameter" "cleaned_crawler_arn" {
  name      = "/${terraform.workspace}/cleaned-crawler/arn"
  type      = "String"
  overwrite = true
  value     = module.cleaned_crawler.crawler_arn
}

resource "aws_ssm_parameter" "curated_crawler_name" {
  name      = "/${terraform.workspace}/curated-crawler/name"
  type      = "String"
  overwrite = true
  value     = module.curated_crawler.crawler_name
}

resource "aws_ssm_parameter" "curated_crawler_arn" {
  name      = "/${terraform.workspace}/curated-crawler/arn"
  type      = "String"
  overwrite = true
  value     = module.curated_crawler.crawler_arn
}

resource "aws_ssm_parameter" "cleaned_database_name" {
  name      = "/${terraform.workspace}/cleaned-database/name"
  type      = "String"
  overwrite = true
  value     = module.cleaned_crawler.glue_catalog_database_name
}

resource "aws_ssm_parameter" "curated_database_name" {
  name      = "/${terraform.workspace}/curated-database/name"
  type      = "String"
  overwrite = true
  value     = module.curated_crawler.glue_catalog_database_name
}

resource "aws_ssm_parameter" "cleaned_crawler_role_arn" {
  name      = "/${terraform.workspace}/cleaned-crawler-role/arn"
  type      = "String"
  overwrite = true
  value     = aws_iam_role.cleaned_crawler_role.arn
}

resource "aws_ssm_parameter" "curated_crawler_role_arn" {
  name      = "/${terraform.workspace}/curated-crawler-role/arn"
  type      = "String"
  overwrite = true
  value     = aws_iam_role.curated_crawler_role.arn
}