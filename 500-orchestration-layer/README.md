# 500-Orchestration Layer #

Layer responsável pela criação de recursos ligados a orquestração

### Recursos criados ###

Para realizar a orquestração desses processos foi criado uma StepFunctions.

A stepfunction e o schedule são criadas no arquivo ```main.tf``` das layers 501 e 502, onde realizamos a chamado do módulo.

* 501-stepfunctions

    Nessa camada será criado a stepfunction que irá orquestrar a ingestão do dado, processamento e execução do crawler. Para isso foi criado um eventbridge que irá disparar de forma automática o fluxo diariamente. 

    Além da StepFunctions temos os resources para criação das roles/policies utilizadas pelo serviço que se encontram no arquivo ```iam.tf```.

* 502-eventbridge
    
    Nessa camada é criado um schedule do EventBridge para iniciar a StepFunctions uma vez por dia em determinado horário.

Para preencher as variáveis para o provisionamento do serviço realizamos a passagem de alguns campos, eles são preenchidos a partir de variáveis vinda do Parameters Store e ```variables.tf```.

Para realizar o deploy desta layer é necessário acessarmos a pasta do recurso onde se encontra o arquivo main.tf e seguirmos os seguintes comandos de terraform.

    $ terraform init -backend-config="./etc/backend/{workspace}.conf"
    $ terraform workspace new {workspace}
    $ terraform workspace select {workspace}
    $ terraform apply -var-file="./etc/tfvars/{workspace}.tfvars"

Campo {workspace} deve ser substituído pelo workspace desejado sendo: 

* dev - para conta de desenvolvimento
* prod - para conta de produção