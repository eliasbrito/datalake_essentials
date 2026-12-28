################################################################################
# 1. REGISTRO DINÂMICO DOS buckets S3 (Data Lake Locations)
################################################################################

resource "aws_lakeformation_resource" "buckets" {
  for_each   = var.buckets_to_register
  arn        = each.value
  role_arn   = aws_iam_role.lakeformation_role.arn
  depends_on = [aws_iam_role_policy.lakeformation_s3_data_access]
}

################################################################################
# 2. PERMISSÕES DE ACESSO FÍSICO AOS buckets (DATA_LOCATION_ACCESS)
################################################################################

resource "aws_lakeformation_permissions" "data_location" {
  for_each    = var.data_location_permissions
  principal   = each.value.principal
  permissions = ["DATA_LOCATION_ACCESS"]

  data_location {
    arn = aws_lakeformation_resource.buckets[each.value.bucket_key].arn
  }
}

################################################################################
# 3. PERMISSÕES EM BANCOS DO CATÁLOGO (Databases)
################################################################################

resource "aws_lakeformation_permissions" "database" {
  for_each    = var.database_permissions
  principal   = each.value.principal
  permissions = each.value.permissions

  database {
    name = each.value.database_name
  }
}

################################################################################
# 4. PERMISSÕES EM TODAS AS TABELAS DE UM BANCO (Wildcard)
################################################################################

resource "aws_lakeformation_permissions" "table_wildcard" {
  for_each    = var.table_wildcard_permissions
  principal   = each.value.principal
  permissions = each.value.permissions

  table {
    database_name = each.value.database_name
    wildcard      = true
  }
}

################################################################################
# 5. PERMISSÕES EM TABELAS ESPECÍFICAS
################################################################################

resource "aws_lakeformation_permissions" "specific_table" {
  for_each    = var.specific_table_permissions
  principal   = each.value.principal
  permissions = each.value.permissions

  table {
    database_name = each.value.database_name
    name          = each.value.table_name
  }
}