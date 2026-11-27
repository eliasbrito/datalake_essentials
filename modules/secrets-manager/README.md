## AWS Secrets Manager

Este módulo cria um cofre de segredos no AWS Secrets Manager criptografado com chave KMS para armazenar credenciais de bancos de dados e chaves de API do Data Lake Essentials.

> **Boa prática de segurança:** Este módulo cria apenas a estrutura do cofre, sem gravar senhas em texto aberto no código Terraform. Após o deploy, insira o valor real do segredo diretamente no Console da AWS ou via AWS CLI.

### Recursos criados
* `aws_secretsmanager_secret`: Cofre de segredos configurado com criptografia KMS e janela de recuperação contra exclusão acidental

### Exemplo de uso

```hcl
module "secrets_manager" {
  source                  = "../../modules/secrets-manager"
  secrets_name            = "datalake-essentials/dev/api/minha-api"
  description             = "Chave de acesso da API de Vendas"
  kms_key_id              = data.aws_ssm_parameter.kms_key_arn.value
  recovery_window_in_days = 30
}