## AWS Glue Job

Este módulo cria um robô de processamento (AWS Glue Job) padronizado para o Data Lake Essentials e, opcionalmente, sua configuração de segurança com criptografia via chave KMS.

### Recursos criados
* `aws_glue_job`: Robô de processamento Spark (Python 3) no formato `<project_name>-<job_name>-<workspace>`, com logs contínuos no CloudWatch ativados
* `aws_glue_security_configuration` *(opcional)*: Configuração de criptografia no formato `<project_name>-<job_name>-sec-config-<workspace>` (criada automaticamente quando `kms_key_arn` é informado)

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão |
|------|-----------|------|--------|
| `project_name` | Nome global do projeto para padronização | `string` | `"datalake-essentials"` |
| `job_name` | Nome base do Glue Job | `string` | `"glue-job"` |
| `role_glue_job_arn` | ARN do crachá IAM com permissões do robô | `string` | `""` |
| `kms_key_arn` | ARN da chave KMS para criptografar dados no S3 e bookmarks | `string` | `null` |
| `security_configuration_name` | Nome de uma configuração de segurança já existente (opcional) | `string` | `null` |
| `glue_version` | Versão do motor AWS Glue | `string` | `"4.0"` |
| `worker_type` | Porte da máquina alocada (`Standard`, `G.1X`, `G.2X`, `G.4X` ou `G.8X`) | `string` | `"G.1X"` |
| `number_of_workers` | Quantidade de máquinas alocadas durante a execução | `number` | `2` |
| `support_bucket_name` | Nome do bucket S3 de suporte onde o script Python está salvo | `string` | `""` |
| `script_location_s3` | Caminho da pasta do script dentro do bucket de suporte | `string` | `""` |
| `script_file_name` | Nome do arquivo `.py` principal que o robô vai executar | `string` | `""` |
| `source_bucket_name` | Nome do bucket S3 de origem dos dados | `string` | `""` |
| `destination_bucket_name` | Nome do bucket S3 de destino dos dados | `string` | `""` |
| `arguments` | Mapa de argumentos padrão (`job_language`, `job_bookmark_option`, `enable_job_insights`) | `map(string)` | `python` / `disabled` / `false` |
| `bookmark_options` | Dicionário tradutor de opções de bookmark (`enabled`, `disabled`, `paused`) | `map(string)` | Mapa interno AWS Glue |
| `extra_py_files` | Lista de endereços S3 (`.py`, `.zip`, `.whl`) carregados via `--extra-py-files` | `list(string)` | `[]` |
| `additional_python_modules` | Lista de bibliotecas Python instaladas ao ligar o Job (ex: `pg8000`, `awswrangler`) | `list(string)` | `[]` |
| `extra_arguments` | Dicionário opcional de argumentos extras mesclados no `default_arguments` | `map(string)` | `{}` |
| `description` | Descrição humana da função do robô | `string` | `""` |
| `max_retries` | Número máximo de novas tentativas automáticas em caso de falha | `number` | `0` |
| `timeout` | Tempo limite máximo de execução em minutos (trava FinOps) | `number` | `60` |
| `max_concurrent` | Quantidade máxima de execuções simultâneas do mesmo Job | `number` | `1` |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `glue_job_name` | O nome oficial do AWS Glue Job criado |
| `glue_job_arn` | O endereço único (ARN) do AWS Glue Job criado |