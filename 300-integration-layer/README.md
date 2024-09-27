# 300 - Integration Layer #

Layer responsável pela criação da camada de integração. Essa layer é composta por serviços como: Amazon SNS e AWS Glue Connection para o banco de dados MySQL.

### Recursos criados ###

* _301-sns_
    
    Nessa camada é criado um tópico do SNS responsável notificar erros durante a execucão da StepFunctions.

* _302-glue-connection_
    
    Nessa camada é criado uma glue connection para conexão com o banco de dados de origem MySQL.

Para realizar o deploy desta layer é necessario acessarmos a pasta do recurso onde se encontra o arquivo ```main.tf``` e seguirmos os seguintes comandos de terraform.

    $ terraform init -backend-config="./etc/backend/{workspace}.conf"
    $ terraform workspace new {workspace}
    $ terraform workspace select {workspace}
    $ terraform apply -var-file="./etc/tfvars/{workspace}.tfvars"


Campo {workspace} deve ser substituído pelo workspace desejado, sendo:

* dev - para conta de desenvolvimento
* prod - para conta de produção