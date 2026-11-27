## AWS Step Functions

Este módulo cria uma máquina de estados (AWS Step Functions) dinâmica junto com seu crachá e política IAM de Privilégio Mínimo para orquestrar pipelines no Data Lake Essentials.

### Recursos criados
* `aws_sfn_state_machine`: Maestro no formato `<project_name>-<name>-<workspace>`
* `aws_iam_role`: Crachá exclusivo do serviço Step Functions (`<project_name>-<name>-role-<workspace>`)
* `aws_iam_policy` e `aws_iam_role_policy_attachment` *(criados automaticamente conforme as listas preenchidas)*: Permissões restritas para Glue Jobs, Glue Crawlers e funções Lambda

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão | Obrigatório |
|------|-----------|------|--------|:-----------:|
| `project_name` | Nome global do projeto | `string` | `"datalake-essentials"` | Não |
| `name` | Nome base da Step Function | `string` | — | Sim |
| `state_machine_definition` | JSON (Amazon States Language) com o fluxo de execução | `string` | — | Sim |
| `type` | Tipo da Step Function (`STANDARD` ou `EXPRESS`) | `string` | `"STANDARD"` | Não |
| `glue_job_arns_to_allow` | Lista de ARNs de Glue Jobs permitidos | `list(string)` | `[]` | Não |
| `glue_crawler_arns_to_allow` | Lista de ARNs de Glue Crawlers permitidos | `list(string)` | `[]` | Não |
| `lambda_arns_to_allow` | Lista de ARNs de funções Lambda permitidas | `list(string)` | `[]` | Não |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `state_machine_arn` | Endereço único (ARN) da Step Function criada |
| `state_machine_name` | Nome oficial da Step Function criada |
| `statemachine_role_arn` | Endereço único (ARN) da IAM Role da Step Function |