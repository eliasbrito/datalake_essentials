################################################################################
# MODULE - LAKEFORMATION CALL
################################################################################

module "lakeformation" {
  source = "../../modules/lakeformation"

  # PVariáveis da camada para dentro do módulo
  project_name = var.project_name
  query_tables = var.query_tables
}