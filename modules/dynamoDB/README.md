## Amazon DynamoDB

Este módulo cria uma tabela no Amazon DynamoDB com criptografia automática (KMS) e backup contínuo (Point-in-Time Recovery) ativados por padrão.

### Padrão de nomenclatura
O nome final da tabela é composto automaticamente por:
`<project_name>-<dynamodb_table_name>-<workspace>`

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão |
|------|-----------|------|--------|
| `project_name` | Nome global do projeto | `string` | `"datalake-essentials"` |
| `kms_key_arn` | ARN da chave KMS para criptografia | `string` | `null` |
| `dynamodb_table_name` | Nome base da tabela | `string` | `"dynamodb_table"` |
| `dynamodb_table_billing_mode` | Modo de cobrança (`PAY_PER_REQUEST` ou `PROVISIONED`) | `string` | `"PAY_PER_REQUEST"` |
| `dynamodb_table_hash_key` | Nome da chave principal (Partition Key) | `string` | `"hash_key"` |
| `dynamodb_table_hash_key_attribute_type` | Tipo da chave principal (`S`, `N` ou `B`) | `string` | `"S"` |
| `dynamodb_table_range_key` | Nome da chave secundária opcional (Sort Key) | `string` | `"table_name"` |
| `dynamodb_table_range_key_attribute_type` | Tipo da chave secundária (`S`, `N` ou `B`) | `string` | `"S"` |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `dynamodb_table_name` | Nome oficial da tabela criada |
| `dynamodb_table_arn` | Endereço único (ARN) da tabela criada |