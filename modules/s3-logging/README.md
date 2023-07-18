# **Amazon S3**

Este modulo cria o bucket de logging.

1. Este modulo é utilizado para criar o bucket de logging.

## **Funcionamento**

### **Como utilizar o modulo**

1. Para executar este módulo, basta fazer a chamada do módulo.

- `source` O path de onde se encontra o módulo deve ser chamado.

    ```
    source= "../../modules/s3-logging"
    ``` 

2. O nome do bucket é composto da seguinte forma:

    ```
    ${module.workspace.organization}-${var.bucket_prefix}-${var.aws_region}-${var.account_id}-${module.workspace.environment}


    ${module.workspace.organization} - Preenchido automaticamente pelo módulo workspace
    ${var.bucket_prefix} - Nome do bucket preenchido no arquivo variables.tf do caminho 200-storage-layer/201-s3-logging
    ${var.aws_region} - Região da aws preenchida no arquivo variables.tf do caminho 200-storage-layer/201-s3-logging
    ${var.account_id} - Preenchido automaticamente
    ${module.workspace.environment} - Preenchido automaticamente pelo módulo workspace 
    ```

3. Para a criação dos s3 buckets assumimos alguns valores por padrão que podem ser alterados no arquivo variables.tf no caminho `200-storage-layer/201-s3-logging`, caso contrário serão assumidos os valores default do módulo.

- Para sua execução realizamos a chamada do `main.tf` localizado na pasta 200-storage-layer/201-s3-logging. Abaixo temos o exemplo do código na `main.tf`

  ```
    module "logging_s3_bucket" {
    source                = "../../modules/s3-logging"

    aws_region            = "${var.aws_region}"
    account_id            = "${data.aws_caller_identity.current.account_id}"
    logging_bucket_prefix = "${var.logging_bucket_prefix}"
    }
  ```
  
## **Inputs**

Estas entradas devem ser preenchidas de acordo com o caso de utilização.


| Nome | Descrição | Tipo | Valor padrão |
|------|-------------|------|---------|
| logging_bucket_prefix | Nome do bucket de logging | `string` | `sal` |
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