## AWS Lake Formation (Módulo Genérico)

Este módulo cria a estrutura de governança no AWS Lake Formation de forma 100% desacoplada: cria o crachá IAM com permissões dinâmicas para S3 e KMS, registra os buckets S3 informados e aplica permissões de localização, bancos e tabelas no Glue Data Catalog.

### Recursos criados
* `aws_iam_role` e `aws_iam_role_policy`: Crachá do Lake Formation com acesso automático a todos os buckets informados em `buckets_to_register` e à chave `kms_key_arn`
* `aws_lakeformation_resource`: Registro dos buckets S3 sob governança
* `aws_lakeformation_permissions`: Permissões de `DATA_LOCATION_ACCESS`, bancos (`database`), curingas de tabelas (`wildcard`) e tabelas específicas

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão |
|------|-----------|------|--------|
| `project_name` | Nome global do projeto | `string` | `"datalake-essentials"` |
| `kms_key_arn` | ARN da chave KMS para criptografia (opcional) | `string` | `null` |
| `buckets_to_register` | Mapa `{ apelido = arn }` de buckets S3 para registrar | `map(string)` | `{}` |
| `data_location_permissions` | Mapa de permissões de acesso aos buckets (`principal`, `bucket_key`) | `map(object)` | `{}` |
| `database_permissions` | Mapa de permissões em Databases (`principal`, `database_name`, `permissions`) | `map(object)` | `{}` |
| `table_wildcard_permissions` | Mapa de permissões para todas as tabelas de um Database | `map(object)` | `{}` |
| `specific_table_permissions` | Mapa de permissões para tabelas individuais pelo nome | `map(object)` | `{}` |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `lakeformation_role_arn` | ARN do crachá IAM criado para o AWS Lake Formation |
| `registered_s3_buckets` | Mapa `{ apelido = arn }` dos buckets S3 registrados |