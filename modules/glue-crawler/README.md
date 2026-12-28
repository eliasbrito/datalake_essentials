## AWS Glue Crawler

Este módulo cria um banco de dados (Database) no AWS Glue Data Catalog e um robô rastreador (Glue Crawler) apontando para um ou mais caminhos dentro de um bucket Amazon S3.

### Recursos criados
* `aws_glue_catalog_database`: Estante virtual no formato `<crawler_database_name>_<workspace>`
* `aws_glue_crawler`: Robô rastreador no formato `<project_name>-<crawler_name>-<workspace>`

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão | Obrigatório |
|------|-----------|------|--------|:-----------:|
| `project_name` | Nome do projeto para padronização | `string` | `"datalake-essentials"` | Não |
| `bucket_name` | Nome do bucket S3 alvo | `string` | — | Sim |
| `crawler_database_name` | Nome base do banco no Glue Catalog | `string` | — | Sim |
| `crawler_name` | Nome base do Glue Crawler | `string` | — | Sim |
| `crawler_role` | ARN da IAM Role usada pelo Crawler | `string` | — | Sim |
| `crawler_table_prefix` | Prefixo para as tabelas criadas | `string` | `""` | Não |
| `crawler_targets` | Lista de subpastas dentro do bucket S3 | `list(string)` | `[""]` | Não |
| `schedule` | Expressão cron de agendamento | `string` | `null` | Não |
| `security_configuration_name` | Nome da configuração de segurança KMS | `string` | `null` | Não |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `crawler_arn` | ARN do AWS Glue Crawler criado |
| `crawler_name` | Nome do AWS Glue Crawler criado |
| `glue_catalog_database_name` | Nome do AWS Glue Catalog Database criado |