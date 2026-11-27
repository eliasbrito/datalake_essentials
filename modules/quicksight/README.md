## Amazon QuickSight & Athena (Módulo Genérico)

Este módulo cria a camada de visualização de forma 100% desacoplada: configura o Workgroup do Amazon Athena, o crachá IAM com Privilégio Mínimo (e suporte opcional a KMS), os grupos e membros no QuickSight, o Data Source conectado ao Athena e os Datasets em modo `DIRECT_QUERY`.

### Recursos criados
* `aws_athena_workgroup`: Workgroup no formato `<athena_workgroup_name>-<workspace>`
* `aws_iam_role`, `aws_iam_policy` e `aws_iam_role_policy_attachment`: Permissões de leitura nos buckets informados, escrita de resultados do Athena, acesso opcional à chave KMS, Athena e Glue
* `aws_quicksight_group` e `aws_quicksight_group_membership`: Grupos e colaboradores do QuickSight
* `aws_quicksight_data_source`: Conexão entre o QuickSight e o Athena
* `awscc_quicksight_data_set`: Conjuntos de dados (Datasets) mapeados para as tabelas do Athena

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão | Obrigatório |
|------|-----------|------|--------|:-----------:|
| `account_id` | ID numérico da conta AWS | `string` | — | Sim |
| `curated_database_name` | Nome do Database `curated` no Glue Catalog | `string` | — | Sim |
| `curated_bucket_arn` | ARN do bucket S3 `curated` | `string` | — | Sim |
| `support_bucket_arn` | ARN do bucket S3 `support` | `string` | — | Sim |
| `support_bucket_name` | Nome do bucket S3 `support` | `string` | — | Sim |
| `kms_key_arn` | ARN opcional da chave KMS para criptografia | `string` | `null` | Não |
| `project_name` | Nome global do projeto | `string` | `"datalake-essentials"` | Não |
| `aws_region` | Região da AWS | `string` | `"us-east-1"` | Não |
| `aws_data_catalog` | Catálogo de dados no Athena | `string` | `"AwsDataCatalog"` | Não |
| `athena_workgroup_name` | Nome base do Workgroup Athena | `string` | `"datalake-essentials"` | Não |
| `athena_output` | Prefixo da pasta de saída no bucket `support` | `string` | `"aws-athena-query-results"` | Não |
| `group_prefix` | Lista de grupos do QuickSight | `list(string)` | `["quicksight-author-group"]` | Não |
| `member_name` | Lista de usuários e grupos (`username`, `group`) | `list(map(string))` | `[]` | Não |
| `athena_table` | Lista de tabelas do Athena para criar Datasets | `list(string)` | `[]` | Não |
| `table_schema_dataset` | Esquema de colunas de cada tabela | `list(list(map(string)))` | `[]` | Não |
| `permissions_datasource` | Permissões do grupo no Data Source | `list(string)` | Lista padrão QuickSight | Não |
| `permissions_dataset` | Permissões do grupo nos Datasets | `list(string)` | Lista padrão QuickSight | Não |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `athena_workgroup_name` | Nome oficial do Workgroup do Athena criado |
| `quicksight_data_source_arn` | ARN do Data Source do QuickSight |
| `quicksight_role_arn` | ARN da IAM Role do QuickSight |