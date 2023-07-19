# **Amazon DynamoDB**
Este módulo é responsável pela criação da tabela do DynamoDB.

## **Funcionamento**

1. Para executar este módulo, basta fazer a chamada do módulo.

- `source` O path onde se encontra o módulo deve ser chamado.

    ```
    source= "../../modules/dynamodb"
    ``` 


2. O nome da tabela do DynamoDB é composto da seguinte forma:

    ```
    "${module.workspace.organization}-${var.dynamodb_table_name}-${module.workspace.environment}"

    ${module.workspace.organization} - Preenchido automaticamente pelo módulo workspace 
    ${var.dynamodb_table_name} - Nome da tabela preenchido no arquivo variables.tf do caminho 200-storage-layer/205-dynamodb
    ${module.workspace.environment} - Preenchido automaticamente pelo módulo workspace
    ```

3. Para a criação da tabela, assumimos alguns valores por padrão que podem ser alterados no arquivo `variables.tf` no caminho `200-storage-layer/205-dynamodb`, caso contrário serão assumidos os valores default do módulo.

- Para sua execução realizamos a chamada do `main.tf` localizado na pasta `200-storage-layer/205-dynamodb`. Abaixo temos o exemplo do código na `main.tf`

    ```
    module "dynamodb_approvals_table" {
        source = "../../modules/dynamodb"
        dynamodb_table_name     = "${var.dynamodb_table_name}"
        dynamodb_table_hash_key = "${var.dynamodb_table_hash_key}"
    }
    ```
## **Inputs**

Estas entradas devem ser preenchidas de acordo com o caso de utilização.

| Nome | Descrição | Tipo | Default |
|------|-------------|------|:---------:|
| dynamodb_table_name | Nome da tabela | `string` | `"dynamodb_table"` |
| dynamodb_table_billing_mode | Método de cobrança da taxa de transferência de leitura e gravação | `string` | `"PAY_PER_REQUEST"` |
| dynamodb_table_hash_key | Hash Key | `string` | `"hash_key"` |
| dynamodb_table_range_key | Range Key | `string` | `"table_name"` |
| dynamodb_table_hash_key_attribute_type | Tipo do Atributo Hash Key | `string` | `S` |
| dynamodb_table_range_key_attribute_type | Tipo do Atributo Range Key | `string` | `S` |


## **Outputs**

| Nome | Descrição |
|------|-------------|
| dynamodb_table_name | Nome da tabela |