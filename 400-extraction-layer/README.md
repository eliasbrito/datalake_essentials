# 400-Processing Layer #

Layer responsável pela camada de computação onde é realizado o processamento dos dados dos buckets de:

* Ingestão na Raw
* Raw para Cleaned 
* Cleaned para Curated

### Recursos criados ###

Para realizar o processamento desses dados são criados um lambda para o processo de extração incremental, 2 glue jobs e um ECS Fargate para o processo de carga histórica.

* _401-lambda_

    Nessa camada é criado o lambda que faz o processo de extração incremental. O serviço é criado no arquivo ```main.tf``` onde realizamos a chamada do modulo.
    Além do Lambda temos os resources para criação das roles/policies utilizadas pelo lambda que se encontram no arquivo ```iam.tf```.

* _402-glue-job_
    
    Nessa camada são criados dois glue jobs responsáveis pelo processamento dos dados. Eles são criados no arquivo main.tf onde realizamos a chamada dos modulos.

    * CLIENTE-raw-to-cleaned-{workspace}
    * CLIENTE-cleaned-to-curated-{workspace}

    Além dos Glue Jobs temos os resources para criação das roles/policies utilizadas pelos jobs que se encontram no arquivo ```iam.tf```.

* _403-ecs_

    Nessa camada é criado o cluster do ECS e a task definition para o processo de carga histórica.
    Além do cluster e a task definition temos os resources para criação das roles/policies utilizadas pela task que se encontram no arquivo ```iam.tf```.

Para preencher as variáveis para o provisionamento do serviço realizamos a passagem de alguns campos, eles são preenchidos a partir de variáveis vinda do Parameters Store e ```variables.tf```.

Para realizar o deploy desta layer é necessario acessarmos a pasta do recurso onde se encontra o arquivo ```main.tf``` e seguirmos os seguintes comandos de terraform.

    $ terraform init -backend-config="./etc/backend/{workspace}.conf"
    $ terraform workspace new {workspace}
    $ terraform workspace select {workspace}
    $ terraform apply -var-file="./etc/tfvars/{workspace}.tfvars"

Campo {workspace} deve ser substituído pelo workspace desejado sendo:

* dev - para conta de desenvolvimento
* prod - para conta de produção