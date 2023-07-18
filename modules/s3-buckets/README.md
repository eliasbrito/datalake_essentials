# **Amazon S3**

Este modulo cria os s3 Buckets.

1. Este modulo é utilizado para criar os buckets de Support, Landing, Raw, Standard e Consumer.

## **Funcionamento**

### **Como utilizar o modulo**

1. Para executar este módulo, basta fazer a chamada do módulo.

- `source` O path de onde se encontra o módulo deve ser chamado.

    ```
    source= "../../modules/s3-buckets"
    ``` 

2. As bucket policies ficam no caminho `200-storage-layer/202-s3-buckets/bucket_policies`

3. O nome do bucket é composto da seguinte forma:

    ```
    ${module.workspace.organization}-${var.bucket_prefix}-${var.aws_region}-${var.account_id}-${module.workspace.environment}


    ${module.workspace.organization} - Preenchido automaticamente pelo módulo workspace
    ${var.bucket_prefix} - Nome do bucket preenchido no arquivo variables.tf do caminho 200-storage-layer/202-s3-buckets
    ${var.aws_region} - Região da aws preenchida no arquivo variables.tf do caminho 200-storage-layer/202-s3-buckets
    ${var.account_id} - Preenchido automaticamente
    ${module.workspace.environment} - Preenchido automaticamente pelo módulo workspace 
    ```

4. Para a criação dos s3 buckets assumimos alguns valores por padrão que podem ser alterados no arquivo variables.tf no caminho `200-storage-layer/202-s3-buckets`, caso contrário serão assumidos os valores default do módulo.

- Para sua execução realizamos a chamada do `main.tf` localizado na pasta `200-storage-layer/202-s3-buckets`. Abaixo temos o exemplo do código na `main.tf`

  ```
  # SUPPORT BUCKET
  module "support_s3_bucket" {
    source            = "../../modules/s3-buckets"

    aws_region        = "${var.aws_region}"
    account_id        = "${data.aws_caller_identity.current.account_id}"
    bucket_prefix     = "${var.support_bucket_prefix}"
    enable_versioning = "${var.support_enable_versioning}"
    enable_logging    = local.support_enable_logging
    bucket_acl        = local.support_bucket_acl
  }

  # LANDING BUCKET
  module "landing_s3_bucket" {
    source                = "../../modules/s3-buckets"

    aws_region            = "${var.aws_region}"
    account_id            = "${data.aws_caller_identity.current.account_id}"
    bucket_prefix         = "${var.landing_bucket_prefix}"
    enable_versioning     = "${var.landing_enable_versioning}"
    enable_logging        = local.landing_enable_logging
    bucket_acl            = local.landing_bucket_acl
    bucket_policy         = local.landing_bucket_policy
  }

  # RAW BUCKET
  module "raw_s3_bucket" {
    source            = "../../modules/s3-buckets"

    aws_region        = "${var.aws_region}"
    account_id        = "${data.aws_caller_identity.current.account_id}"
    bucket_prefix     = "${var.raw_bucket_prefix}"
    enable_versioning = "${var.raw_enable_versioning}"
    enable_logging    = local.raw_enable_logging
    bucket_acl        = local.raw_bucket_acl
  }

  # STANDARD BUCKET
  module "standard_s3_bucket" {
    source            = "../../modules/s3-buckets"

    aws_region        = "${var.aws_region}"
    account_id        = "${data.aws_caller_identity.current.account_id}"
    bucket_prefix     = "${var.standard_bucket_prefix}"
    enable_versioning = "${var.standard_enable_versioning}"
    enable_logging    = local.standard_enable_logging
    bucket_acl        = local.standard_bucket_acl
  }

  # CONSUMER BUCKET
  module "consumer_s3_bucket" {
    source            = "../../modules/s3-buckets"

    aws_region        = "${var.aws_region}"
    account_id        = "${data.aws_caller_identity.current.account_id}"
    bucket_prefix     = "${var.consumer_bucket_prefix}"
    enable_versioning = "${var.consumer_enable_versioning}"
    enable_logging    = local.consumer_enable_logging
    bucket_acl        = local.consumer_bucket_acl
  }
  ```
  
## **Inputs**

Estas entradas devem ser preenchidas de acordo com o caso de utilização.


| Nome | Descrição | Tipo | Valor padrão |
|------|-------------|------|---------|
| support_bucket_prefix | Nome do bucket de suporte | `string` | `support` |
| landing_bucket_prefix | Nome do bucket de landing | `string` | `landing` |
| raw_bucket_prefix | Nome do bucket de raw | `string` | `raw` |
| standard_bucket_prefix | Nome do bucket de standard | `string` | `standard` |
| consumer_bucket_prefix | Nome do bucket de consumer | `string` | `consumer` |
| support_enable_versioning | Variável utilizada para habilitar versionamento no bucket de suporte. Valores possíveis: Enabled ou Disabled | `string` | `Enabled` |
| landing_enable_versioning | Variável utilizada para habilitar versionamento no bucket de landing. Valores possíveis: Enabled ou Disabled | `string` | `Enabled` |
| raw_enable_versioning | Variável utilizada para habilitar versionamento no bucket de raw. Valores possíveis: Enabled ou Disabled | `string` | `Enabled` |
| standard_enable_versioning | Variável utilizada para habilitar versionamento no bucket de standard. Valores possíveis: Enabled ou Disabled | `string` | `Enabled` |
| consumer_enable_versioning | Variável utilizada para habilitar versionamento no bucket de consumer. Valores possíveis: Enabled ou Disabled | `string` | `Enabled` |
| support_enable_logging | Variável utilizada para habilitar a configuração de logging no bucket de suporte. Para habilitar essa configuração basta preencher a variável com "Enabled", caso não queira essa configuração, basta deixar a variável vazia ("") | `string` | `Enabled` |
| landing_enable_logging | Variável utilizada para habilitar a configuração de logging no bucket de landing. Para habilitar essa configuração basta preencher a variável com "Enabled", caso não queira essa configuração, basta deixar a variável vazia ("") | `string` | `Enabled` |
| raw_enable_logging | Variável utilizada para habilitar a configuração de logging no bucket de raw. Para habilitar essa configuração basta preencher a variável com "Enabled", caso não queira essa configuração, basta deixar a variável vazia ("") | `string` | `Enabled` |
| standard_enable_logging | Variável utilizada para habilitar a configuração de logging no bucket de standard. Para habilitar essa configuração basta preencher a variável com "Enabled", caso não queira essa configuração, basta deixar a variável vazia ("") | `string` | `Enabled` |
| consumer_enable_logging | Variável utilizada para habilitar a configuração de logging no bucket de consumer. Para habilitar essa configuração basta preencher a variável com "Enabled", caso não queira essa configuração, basta deixar a variável vazia ("") | `string` | `Enabled` |
| support_bucket_acl | Variável utilizada para habilitar ACL no bucket de support. Os valores válidos são private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write e null para desabilitar acl | `string` | `log-delivery-write` |
| landing_bucket_acl | Variável utilizada para habilitar ACL no bucket de landing. Os valores válidos são private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write e null para desabilitar acl | `string` | `null` |
| raw_bucket_acl | Variável utilizada para habilitar ACL no bucket de raw. Os valores válidos são private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write e null para desabilitar acl | `string` | `log-delivery-write` |
| standard_bucket_acl | Variável utilizada para habilitar ACL no bucket de standard. Os valores válidos são private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write e null para desabilitar acl | `string` | `log-delivery-write` |
| consumer_bucket_acl | Variável utilizada para habilitar ACL no bucket de consumer. Os valores válidos são private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write e null para desabilitar acl | `string` | `log-delivery-write` |
| support_bucket_policy_path | Variável utilizada para habilitar bucket policy no bucket de support. Para habilitar essa configuração, basta preencher a variável com o path do arquivo .json da policy, caso não queira essa configuração, basta deixar a variável como (null) | `string` | `null` |
| landing_bucket_policy_path | Variável utilizada para habilitar bucket policy no bucket de landing. Para habilitar essa configuração, basta preencher a variável com o path do arquivo .json da policy, caso não queira essa configuração, basta deixar a variável como (null) | `string` | `./bucket_policies/bucket_policy.json` |
| raw_bucket_policy_path | Variável utilizada para habilitar bucket policy no bucket de raw. Para habilitar essa configuração, basta preencher a variável com o path do arquivo .json da policy, caso não queira essa configuração, basta deixar a variável como (null) | `string` | `null` |
| standard_bucket_policy_path | Variável utilizada para habilitar bucket policy no bucket de standard. Para habilitar essa configuração, basta preencher a variável com o path do arquivo .json da policy, caso não queira essa configuração, basta deixar a variável como (null) | `string` | `null` |
| consumer_bucket_policy_path | Variável utilizada para habilitar bucket policy no bucket de consumer. Para habilitar essa configuração, basta preencher a variável com o path do arquivo .json da policy, caso não queira essa configuração, basta deixar a variável como (null) | `string` | `null` |
| aws_region | Região da aws onde será feito o deploy | `string` | `us-east-1`|

## **Outras variáveis**

A seguinte variável deve permanecer da forma que esta pois é utilizada para receber o ID da conta AWS para dentro do módulo. Esse parameter é utilizado para compor o nome do bucket.

| Nome | Descrição | Tipo | Valor padrão |
|------|-------------|------|---------|
| account_id | ID da conta AWS | `string` | `""` |

## **Outputs**

| Nome | Descrição |
|------|-------------|
| bucket_arn | ARN do bucket |
| bucket_id | Nome do bucket |