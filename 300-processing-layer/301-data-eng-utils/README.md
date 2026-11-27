# 301 - Data Engineering Utils (`301-data-eng-utils`)

## 1. O que é e para que serve

Esta camada centraliza, empacota e publica a biblioteca Python compartilhada [`src/data_eng_utils.py`](src/data_eng_utils.py) para que ela seja reutilizada por **qualquer motor de execução** da camada `300-processing-layer` — tanto **AWS Glue Jobs** quanto **AWS Lambda Functions** — sem duplicação de código entre pastas.

### Funcionalidades disponíveis na biblioteca

- **Nomenclatura e Strings**: `camel_to_snake`, `standardize_columns` (padronização de colunas para `snake_case`).
- **Datas e Janelas de Carga**: `get_now_brt`, `parse_date`, `get_time_path`, `calculate_load_period` (cálculo de extração incremental com suporte a *lookback*, usando `zoneinfo` nativo do Python 3.9+).
- **AWS Secrets Manager & DynamoDB**: `get_secret`, `query_dynamodb_metadata`, `update_dynamodb_metadata` (com paginação e serialização/desserialização nativa via `boto3`).
- **Conexão Universal com Bancos de Dados**: `get_db_connection` com *lazy imports* para PostgreSQL (`pg8000` / `psycopg2`), MySQL (`pymysql`), Oracle (`oracledb` em *Thin Mode*) e SQL Server (`pymssql` / `pyodbc`).
- **Tipagem e Escrita Parquet no S3**: `MSSQL_TO_ATHENA_MAP`, `prepare_dataframe_for_athena`, `write_parquet_to_s3` (via `awswrangler`, com fallback automático para quarentena em caso de conflito de schema).

---

## 2. O que esta camada provisiona

A partir de um único arquivo fonte (`src/data_eng_utils.py`), o Terraform publica os dois formatos exigidos pela AWS:

1. **Arquivo `.py` no S3 (para AWS Glue)**
   - Sobe `src/data_eng_utils.py` para `s3://<support-bucket>/shared-libs/data-eng-utils/data_eng_utils.py`.
   - Monitorado via `etag = filemd5(...)` para atualizar automaticamente sempre que o código Python mudar.
2. **AWS Lambda Layer (para AWS Lambda)**
   - Gera o pacote `builds/data_eng_utils_layer.zip` no layout exigido pela AWS (`python/data_eng_utils.py`), envia para o `support-bucket` e publica uma nova versão em `aws_lambda_layer_version`.
3. **Parâmetros no AWS SSM Parameter Store**
   - `/${module.workspace.environment}/shared-libs/data-eng-utils/s3-uri` → URI S3 do `.py` para `--extra-py-files` do Glue.
   - `/${module.workspace.environment}/shared-libs/data-eng-utils/lambda-layer-arn` → ARN versionado da Lambda Layer.

### Variáveis (`variables.tf`)

| Nome | Descrição | Tipo | Padrão |
|---|---|---|---|
| `aws_region` | Região AWS | `string` | `"us-east-1"` |
| `s3_prefix` | Prefixo no `support-bucket` onde os artefatos são salvos | `string` | `"shared-libs/data-eng-utils"` |
| `lambda_compatible_runtimes` | Runtimes Python suportados pela Lambda Layer (`zoneinfo` exige 3.9+) | `list(string)` | `["python3.9", "python3.10", "python3.11", "python3.12"]` |
| `lambda_compatible_architectures` | Arquiteturas suportadas pela Lambda Layer | `list(string)` | `["x86_64", "arm64"]` |

### Outputs (`outputs.tf`)

| Nome | Descrição |
|---|---|
| `data_eng_utils_s3_uri` | URI S3 de `data_eng_utils.py` para uso em `--extra-py-files` no Glue |
| `data_eng_utils_lambda_layer_arn` | ARN (com versão) da Lambda Layer |
| `data_eng_utils_lambda_layer_version` | Número da versão publicada da Lambda Layer |

---

## 3. Passo a passo para realizar o `apply`

### Pré-requisitos

- Camada **`200-storage-layer/203-s3-buckets`** já aplicada no mesmo ambiente (`workspace`), pois esta camada consulta o parâmetro SSM `/${env}/support-bucket/name`.
- Credenciais AWS configuradas e Terraform `>= 1.1.0, < 2.0.0`.
- Arquivo de backend correspondente preenchido em `etc/backend/<env>.conf` (`dev.conf`, `stg.conf` ou `prod.conf`).

### Executando o deploy

Entre na pasta da camada:

```bash
cd 300-processing-layer/301-data-eng-utils
```

1. **Inicialize o Terraform com o backend do ambiente desejado** (ex.: `dev`):

   ```bash
   terraform init -reconfigure -backend-config=etc/backend/dev.conf
   ```

2. **Selecione ou crie o workspace do ambiente** (`dev`, `stg` ou `prod`):

   ```bash
   terraform workspace select dev || terraform workspace new dev
   ```

3. **Valide o plano de execução**:

   ```bash
   terraform plan -var-file=etc/tfvars/dev.tfvars
   ```
   *(Se não houver variáveis customizadas no `.tfvars`, `terraform plan` já funciona com os valores padrão.)*

4. **Aplique a infraestrutura**:

   ```bash
   terraform apply -var-file=etc/tfvars/dev.tfvars
   ```

> **Atualizando a biblioteca:** sempre que alterar `src/data_eng_utils.py`, basta rodar `terraform apply` novamente nesta pasta. O Terraform detecta a mudança pelo hash MD5/SHA256, atualiza o objeto no S3, publica uma nova versão da Lambda Layer e atualiza os parâmetros no SSM. Em seguida, reaplique as pastas dependentes (ex.: `302-glue-job` ou Lambdas) para que passem a apontar para a nova versão da Layer/configuração.

---

## 4. Como referenciar a biblioteca em outras pastas

### A. Em AWS Glue Jobs (ex.: `300-processing-layer/302-glue-job`)

1. **No Terraform (`main.tf`)**, busque a URI S3 via SSM Parameter Store e passe em `extra_py_files` no módulo `../../modules/glue-job`:

   ```hcl
   data "aws_ssm_parameter" "ssm_param_data_eng_utils_s3_uri" {
     name = "/${module.workspace.environment}/shared-libs/data-eng-utils/s3-uri"
   }

   module "meu_glue_job" {
     source = "../../modules/glue-job"
     # ... demais parâmetros do job ...

     extra_py_files = [
       data.aws_ssm_parameter.ssm_param_data_eng_utils_s3_uri.value
     ]

     # Opcional: drivers/bibliotecas extras necessários para as funções utilizadas
     additional_python_modules = ["pg8000", "awswrangler"]
   }
   ```

   > **Atenção ao IAM:** a role do Glue Job precisa ter permissão `s3:GetObject` no `support-bucket/*` para baixar o arquivo informado em `--extra-py-files`.

2. **No script Python do Glue (`src/*.py`)**, importe normalmente:

   ```python
   from data_eng_utils import (
       logger,
       get_secret,
       get_db_connection,
       prepare_dataframe_for_athena,
       write_parquet_to_s3,
   )

   logger.info("Iniciando processamento no Glue...")
   ```

---

### B. Em AWS Lambda Functions (ex.: `300-processing-layer/303-lambda-...`)

1. **No Terraform (`main.tf`)**, busque o ARN da Layer no SSM Parameter Store e anexe em `layers`:

   ```hcl
   data "aws_ssm_parameter" "ssm_param_data_eng_utils_layer_arn" {
     name = "/${module.workspace.environment}/shared-libs/data-eng-utils/lambda-layer-arn"
   }

   resource "aws_lambda_function" "minha_lambda" {
     # ... demais configurações da Lambda ...
     runtime = "python3.11" # Mínimo recomendado: python3.9+ (por conta de zoneinfo)

     layers = [
       data.aws_ssm_parameter.ssm_param_data_eng_utils_layer_arn.value,
       # Opcional: se usar prepare_dataframe_for_athena / write_parquet_to_s3,
       # inclua também a AWS Managed Layer AWSSDKPandas da sua região/runtime.
     ]
   }
   ```

2. **No handler Python da Lambda**, use os mesmos imports:

   ```python
   from data_eng_utils import (
       logger,
       query_dynamodb_metadata,
       calculate_load_period,
       update_dynamodb_metadata,
   )


   def lambda_handler(event, context):
       logger.info("Executando Lambda com data_eng_utils...")
       # ...
   ```

---

## 5. Ordem recomendada de deploy na camada `300-processing-layer`

1. `200-storage-layer/203-s3-buckets` (garante a existência do `support-bucket` e seu parâmetro no SSM)
2. `300-processing-layer/301-data-eng-utils` (publica a biblioteca no S3, cria a Lambda Layer e exporta os parâmetros no SSM)
3. `300-processing-layer/302-glue-job` (e demais Glue Jobs ou Lambdas que consumam a biblioteca)
