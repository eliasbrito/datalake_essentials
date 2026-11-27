## AWS Budgets (Módulo Genérico)

Este módulo cria um orçamento e alerta de custos no AWS Budgets de forma padronizada e flexível, suportando monitoramento global (conta inteira), por etiqueta de camada (`TagKeyValue`) ou por serviço específico (`Service`).

### Recursos criados
* `aws_budgets_budget`: Orçamento mensal em `USD` no formato `<project_name>-<budget_name>-<workspace>` com notificação automática por e-mail

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão | Obrigatório |
|------|-----------|------|--------|:-----------:|
| `budget_name` | Nome base do orçamento | `string` | — | Sim |
| `limit_amount` | Teto de gastos no período (ex: `"50"`) | `string` | — | Sim |
| `subscriber_email_addresses` | Lista de e-mails para receber os alertas | `list(string)` | — | Sim |
| `project_name` | Nome global do projeto | `string` | `"datalake-essentials"` | Não |
| `budget_type` | Tipo de orçamento (`COST` ou `USAGE`) | `string` | `"COST"` | Não |
| `limit_unit` | Moeda do orçamento | `string` | `"USD"` | Não |
| `time_unit` | Periodicidade (`MONTHLY`, `QUARTERLY`, `ANNUALLY`) | `string` | `"MONTHLY"` | Não |
| `cost_filters` | Lista de filtros (`name`, `values`) | `list(object)` | `[]` | Não |
| `comparison_operator` | Operador de comparação (`GREATER_THAN`, etc.) | `string` | `"GREATER_THAN"` | Não |
| `threshold` | Gatilho do alerta | `number` | `85` | Não |
| `threshold_type` | Tipo do gatilho (`PERCENTAGE` ou `ABSOLUTE_VALUE`) | `string` | `"PERCENTAGE"` | Não |
| `notification_type` | Tipo do alerta (`ACTUAL` ou `FORECASTED`) | `string` | `"FORECASTED"` | Não |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `budget_id` | ID interno do orçamento criado |
| `budget_name` | Nome oficial do orçamento criado |
| `budget_arn` | ARN do orçamento criado |