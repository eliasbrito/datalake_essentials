## AWS S3 Buckets

Este módulo cria um bucket (bucket) no Amazon S3 seguindo as boas práticas de segurança do Data Lake Essentials, com bloqueio total de acesso público, versionamento e criptografia automática.

### Recursos criados
* `aws_s3_bucket`: bucket no formato `<project_name>-<bucket_prefix>-<aws_region>-<account_id>-<workspace>`
* `aws_s3_bucket_public_access_block`: Bloqueio absoluto contra acesso público
* `aws_s3_bucket_server_side_encryption_configuration`: Criptografia com KMS (ou `AES256` caso não haja chave)
* `aws_s3_bucket_versioning`: Controle de versões dos arquivos
* `aws_s3_bucket_ownership_controls` e `aws_s3_bucket_acl`: Controle de posse (com ou sem ACL)
* `aws_s3_bucket_logging` *(opcional)*: Envio de logs de auditoria particionados por data
* `aws_s3_bucket_policy` *(opcional)*: Política de acesso personalizada em JSON
* `aws_s3_bucket_notification` *(opcional)*: Integração com Amazon EventBridge

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão | Obrigatório |
|------|-----------|------|--------|:-----------:|
| `project_name` | Nome do projeto (minúsculas e hífen) | `string` | `"datalake-essentials"` | Não |
| `aws_region` | Região da AWS | `string` | — | Sim |
| `account_id` | ID da conta AWS | `string` | — | Sim |
| `bucket_prefix` | Prefixo funcional (ex: `raw`, `cleaned`) | `string` | — | Sim |
| `kms_key_arn` | ARN da chave KMS para criptografia | `string` | `null` | Não |
| `enable_versioning` | Status do versionamento (`Enabled`/`Suspended`) | `string` | `"Enabled"` | Não |
| `enable_logging` | Nome do bucket de destino para logs | `string` | `""` | Não |
| `bucket_acl` | Regra ACL do bucket | `string` | `null` | Não |
| `bucket_policy` | Política JSON personalizada | `string` | `null` | Não |
| `events_eventbridge` | Ativa envio de eventos para o EventBridge | `bool` | `false` | Não |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `bucket_arn` | ARN oficial do bucket S3 criado |
| `bucket_id` | ID (nome literal) do bucket S3 criado |