# **glue-crawler*


1. Esse módulo cria recursos para a criação de tabelas no Glue, sendo eles:
GlueDatabase para ser o banco onde as tabelas estarão
GlueCrawler para descobrir tabelas no S3 para o caminho determinado


## **Uso**

### **Como usar o módulo:**

1. Para executar esse módulo faça uma chamada "module" do terraform e passando para a variável source
o caminho relativo para essa pasta.

- ex:

    ```
    source= "../../modules/glue-crawler"
    ``` 

2. Para o funcionamento é necessário provisionar valores para determinadas variaveis declaradas no 
arquivo variables.tf .


## **Inputs**

Esses valores devem ser preenchidos conforme a necessidade do usuário

OBS: Para uma descrição mais acurada, olhar o arquivo variables.tf

| Nome | Descrição | Tipo | Default |
|------|-------------|------|---------|
| consumer_bucket_name | Nome para o bucket de consumer | `string` | `""` |
| consumer_bucket_arn | Arn do bucket de consumer | `string` | `""` |
| consumer_crawler_database | Nome da database | `string` | `"consumer"` |
| consumer_crawler_name | Nome do crawler | `string` | `"consumer"` |
| consumer_crawler_table_prefix |Prefixo a ser adicionado para as tabelas descobertas pelo crawler | `string` | `""` |
| consumer_crawler_targets | Diretórios alvo do crawler | `any` | `["corporativo/"]` |
