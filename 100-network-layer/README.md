# 100 - Network Layer #

Layer responsável pelo deploy da VPC e dos security groups. 

### Recursos criados ###

* _101-vpc_
    
    Fará a criação da VPC com 9 subnets, 3 públicas, 3 privadas e 3 data. O bloco CIDR a ser utilizado deve ser prenchido no tfvars.

* _102-security-groups_
    
    Fará a criação dos security groups que utilizaremos nas camadas seguintes. Será criado um security group para o Lambda e um para o ECS Fargate que são responsáveis pelo processo de coleta dos dados na origem.

Para preencher as variáveis para o provisionamento do serviço realizamos a passagem de alguns campos, eles são preenchidos a partir de variáveis vinda do Parameters Store e ```variables.tf```.

Para realizar o deploy desta layer é necessario acessarmos a pasta do recurso onde se encontra o arquivo ```main.tf``` e seguirmos os seguintes comandos de terraform.
	
    $ terraform init -backend-config="./etc/backend/{workspace}.conf"
    $ terraform workspace new {workspace}
    $ terraform workspace select {workspace}
    $ terraform apply -var-file="./etc/tfvars/{workspace}.tfvars"

Campo {workspace} deve ser substituído pelo workspace desejado sendo:

* dev - para conta de desenvolvimento
* prod - para conta de produção