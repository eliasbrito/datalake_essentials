## AWS Glue Crawler
This module is responsible for creating the crawlers, the resources created are:

* Cleaned crawler
* Cleaned database
* Cleaned tables
* Curated crawler
* Curated database
* Curated tables
* Role and Policy for cleaned and curated
* Parameter store

#### Observation
The name of the database, crawler, roles and policies have an `Environment` at the end of the name.

This environment is populated by the workspace module.

#### Terraform example:
`"${var.cleaned_crawler_database}_${module.workspace.environment}"`
`"${var.cleaned_crawler_name}_${module.workspace.environment}"`

The module consists of the following parameters:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| cleaned_crawler_database | Glue database name | `string` | `cleaned` |
| cleaned_crawler_name | Glue crawler name | `string` | `cleaned` |
| cleaned_crawler_table_prefix | The table prefix used for catalog tables that are created | `string` | `""` |
| cleaned_crawler_targets |  Buckets target paths | `any` | `cleaned/` |
| cleaned_tables_name |  List of tables for cleaned | `any` | `cleaned` |
| curated_crawler_database | Glue database name | `string` | `curated` |
| curated_crawler_name | Glue crawler name | `string` | `curated` |
| curated_crawler_table_prefix | The table prefix used for catalog tables that are created | `string` | `""` |
| curated_crawler_targets | Buckets target paths | `any` | `curated/` |
| curated_tables_name | List of tables for curated | `any` | `table_1, table_2` |