# 300 - Governance Layer #
A Governance Layer é responsável por definir e implementar parâmetros de conformidade, segurança e consistência para o pipeline de dados. Esta camada gerencia credenciais, volumes de armazenamento, configurações de banco de dados e serviços relacionados ao OpenMetadata, garantindo a integridade operacional dos sistemas.

### Recursos criados ###

* _300-db-secret
Camada responsável por gerenciar credenciais de banco de dados Aurora referente a metadados do Openmetadata, utilizando o AWS Secrets Manager e o Parameter Store do Systems Manager.

* _301-volume-efs
Camada responsável por configurar parametros de conexão referente ao EFS, responsável por peristir as DAG`s de ingestão do Openmetadata, como Security Groups e Subnets.

* _302-database-rds
Camada responsável pela criação do Cluster de RDS utilizado como metadados do Openmetadata e parâmetros de conexão necessários.

* _303-service-ecs
Camada repsonsável por definições de parâmetros de serviços relacionados ao ECS, que é utilizado para rodar os quatro clusters dedicados ao Openmetadata: Openmetadata_Server, Migrate_All, Airflow e airflow_db_creation.

* _304-load-balancer
Camada repsonsável pala configuração de load-balancers relacionados aos serviços de execução do Openmetadaa e suas devidas conexões, endpoints e target groups.

* _305-iam-user
Camada repsonsável pela criação da role do Openmetadata e conceder as permissões necessárias de acesso a buckets e operações no pipeline.


Para realizar o deploy desta layer é necessario acessarmos a pasta do recurso onde se encontra o arquivo ```main.tf``` e seguirmos os seguintes comandos de terraform.
	
    $ terraform init -backend-config="./etc/backend/{workspace}.conf"
    $ terraform workspace new {workspace}
    $ terraform workspace select {workspace}
    $ terraform apply -var-file="./etc/tfvars/{workspace}.tfvars"

Campo {workspace} deve ser substituído pelo workspace desejado sendo:
* sandbox - para o ambiente de sandbox
* staging - para ambiente de homologação
* prod - para ambiente de produção