## AWS Database Migration Service (DMS)

Este módulo cria a estrutura completa de migração de bancos de dados no AWS DMS para o Data Lake Essentials.

### Recursos criados
* `aws_dms_endpoint` *(source e target)*: Endpoints de origem e destino
* `aws_dms_replication_subnet_group`: Grupo de subnets privadas na VPC
* `aws_dms_replication_instance`: Instância (servidor) de replicação
* `aws_dms_replication_task`: Tarefa que executa a cópia dos dados

### Padrão de nomenclatura
Todos os recursos seguem o formato:
`<project_name>-<nome_do_recurso>-<workspace>`

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão |
|------|-----------|------|--------|
| `project_name` | Nome global do projeto | `string` | `"datalake-essentials"` |
| `source_dms_endpoint_database_name` | Nome do banco de origem | `string` | `"source-database"` |
| `source_dms_endpoint_name` | Nome base do endpoint de origem | `string` | `"source-dms-endpoint"` |
| `source_dms_endpoint_type` | Tipo do endpoint de origem | `string` | `"source"` |
| `source_dms_endpoint_engine_name` | Motor do banco de origem | `string` | `"aurora"` |
| `source_dms_endpoint_extra_connection_attributes` | Atributos extras de conexão na origem | `string` | `""` |
| `source_dms_endpoint_kms_key_arn` | ARN da chave KMS da origem | `string` | `null` |
| `source_dms_endpoint_password` | Senha do banco de origem *(sensível)* | `string` | `null` |
| `source_dms_endpoint_port` | Porta do banco de origem | `number` | `null` |
| `source_dms_endpoint_server_name` | Host do banco de origem | `string` | `""` |
| `source_dms_endpoint_ssl_mode` | Modo SSL da origem | `string` | `"none"` |
| `source_dms_endpoint_username` | Usuário do banco de origem | `string` | `""` |
| `target_dms_endpoint_database_name` | Nome do banco de destino | `string` | `"target-database"` |
| `target_dms_endpoint_name` | Nome base do endpoint de destino | `string` | `"target-dms-endpoint"` |
| `target_dms_endpoint_type` | Tipo do endpoint de destino | `string` | `"target"` |
| `target_dms_endpoint_engine_name` | Motor do destino | `string` | `"aurora"` |
| `target_dms_endpoint_extra_connection_attributes` | Atributos extras de conexão no destino | `string` | `""` |
| `target_dms_endpoint_kms_key_arn` | ARN da chave KMS do destino | `string` | `null` |
| `target_dms_endpoint_password` | Senha do banco de destino *(sensível)* | `string` | `null` |
| `target_dms_endpoint_port` | Porta do banco de destino | `number` | `null` |
| `target_dms_endpoint_server_name` | Host do banco de destino | `string` | `""` |
| `target_dms_endpoint_ssl_mode` | Modo SSL do destino | `string` | `"none"` |
| `target_dms_endpoint_username` | Usuário do banco de destino | `string` | `""` |
| `dms_replication_subnet_group_description` | Descrição do grupo de subnets | `string` | `"Subnet group privado para replicação do DMS"` |
| `dms_replication_subnet_group_name` | Nome base do grupo de subnets | `string` | `"dms-replication-subnet-group"` |
| `dms_replication_subnet_id_0` | ID da subnet privada 0 (AZ A) | `string` | `""` |
| `dms_replication_subnet_id_1` | ID da subnet privada 1 (AZ B) | `string` | `""` |
| `dms_replication_instance_allocated_storage` | Disco em GB da instância | `number` | `50` |
| `dms_replication_instance_apply_immediately` | Aplica alterações imediatamente | `bool` | `false` |
| `dms_replication_instance_auto_minor_version_upgrade` | Atualização automática de versões menores | `bool` | `true` |
| `dms_replication_instance_availability_zone` | Zona física opcional (AZ) | `string` | `null` |
| `dms_replication_instance_engine_version` | Versão do motor DMS | `string` | `null` |
| `dms_replication_instance_kms_key_arn` | ARN da chave KMS da instância | `string` | `null` |
| `dms_replication_instance_multi_az` | Ativa alta disponibilidade Multi-AZ | `bool` | `false` |
| `dms_replication_instance_publicly_accessible` | Permite acesso público pela internet | `bool` | `false` |
| `dms_replication_instance_class` | Porte da máquina DMS | `string` | `"dms.t3.micro"` |
| `dms_replication_instance_name` | Nome base da instância DMS | `string` | `"dms-replication-instance"` |
| `dms_replication_instance_vpc_security_group_ids` | Lista de IDs de Security Groups | `list(string)` | `[]` |
| `dms_replication_task_migration_type` | Tipo de migração (`full-load`, `cdc`, `full-load-and-cdc`) | `string` | `"full-load"` |
| `dms_replication_task_name` | Nome base da tarefa de replicação | `string` | `"dms-replication-task"` |
| `dms_replication_task_settings` | Configurações JSON opcionais da tarefa | `string` | `null` |
| `dms_replication_task_table_mappings` | Regras JSON de seleção de tabelas | `string` | Inclui todos os esquemas e tabelas (`%`) |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `replication_instance_arn` | ARN da Instância de Replicação do DMS |
| `replication_instance_private_ips` | Lista de IPs privados da Instância de Replicação |
| `replication_task_arn` | ARN da Tarefa de Replicação do DMS |
| `source_endpoint_arn` | ARN do Endpoint de Origem |
| `target_endpoint_arn` | ARN do Endpoint de Destino |