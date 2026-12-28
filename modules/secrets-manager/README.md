## AWS Secrets Manager

Este módulo cria um cofre de segredos no AWS Secrets Manager criptografado com chave KMS para armazenar credenciais de bancos de dados e chaves de API do Data Lake Essentials.

> **Boa prática de segurança:** Este módulo cria apenas a estrutura do cofre, sem gravar senhas em texto aberto no código Terraform. Após o deploy, insira o valor real do segredo diretamente no Console da AWS ou via AWS CLI.

### Recursos criados
* `aws_secretsmanager_secret`: Cofre de segredos configurado com criptografia KMS e janela de recuperação contra exclusão acidental

### Parâmetros de entrada

| Nome | Descrição | Tipo | Padrão | Obrigatório |
|------|-----------|------|--------|:-----------:|
| `secrets_name` | Nome (caminho) único do cofre no AWS Secrets Manager | `string` | — | Sim |
| `description` | Descrição humana explicando quais credenciais ficam no cofre | `string` | `"Cofre de segredos seguro do Data Lake"` | Não |
| `kms_key_id` | ARN da chave KMS para criptografia (se `null`, usa a chave padrão da AWS) | `string` | `null` | Não |
| `recovery_window_in_days` | Dias na lixeira ao excluir (`0` ou entre `7` e `30` dias) | `number` | `30` | Não |

### Saídas (Outputs)

| Nome | Descrição |
|------|-----------|
| `secret_arn` | Endereço único (ARN) do Secret criado no Secrets Manager |
| `secret_name` | Nome oficial do Secret criado no Secrets Manager |

### Exemplo de uso

```hcl
module "secrets_manager" {
  source                  = "../../modules/secrets-manager"
  secrets_name            = "datalake-essentials/dev/api/minha-api"
  description             = "Chave de acesso da API de Vendas"
  kms_key_id              = data.aws_ssm_parameter.kms_key_arn.value
  recovery_window_in_days = 30
}