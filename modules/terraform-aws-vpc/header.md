# terraform-aws-vpc    

Este módulo provê uma VPC e subnets públicas e privadas com os recursos específicados.

**Atenção:** o security group `default` não terá regras de ingress ***e*** egress por padrão. Contudo, se `manage_default_security_group = false`, será criada uma regra de ingress que permite tráfego vindo do próprio sg, e uma de egress que permite saída para qualquer destino.

# Uso    

O exemplo abaixo demonstra o uso do módulo sem integrações. É criada uma VPC com 3 subnets para a camada pública,  3 subnets para a camada privada e 3 subnets para a camada de dado em 3 AZs distintas contendo uma única NAT Gateway.

```hcl
module "vpc" {
  source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"

  vpc_name     = "tf-test-vpc"
  organization = "xyzcorporation"
  cidr         = "10.0.0.0/16"
  azs          = ["us-west-2a", "us-west-2b", "us-west-2c"]
}
```  
O exemplo abaixo demonstra o uso do módulo sem integrações. É criada uma VPC com 3 subnets para a camada privada,  3 subnets para a camada intra e 3 subnets para a camada de dado em 3 AZs distintas  


## Integrações  
Este módulo pode ser utilizado com as seguintes integrações:

### VPC Flow Logs  
Permite utilizar um S3 Bucket ou CloudWatch Log Group como destino de flow logs. Como padrão o flow logs já vem habilitado e o seu destino é CloudWatch Log group criado pelo módulo.
Essa integração irá:
- Receber a ARN de um bucket ou log group existente  

Para habilitar essa integração, é necessário passar os seguintes parâmetros:
```hcl
// To use an existing S3 bucket
flow_log_destination_type = "s3"
create_flow_log_cloudwatch_log_group = false
flow_log_destination_arn  = "<ARN of an existing bucket>"
create_endpoint = true                                                                   
endpoints = {                                                                            
  s3 = {
    # interface endpoint
    service             = "s3"
    tags                = { Name = "s3-vpc-endpoint" }
  },
}

// To use an existing CloudWatch Log Group
create_flow_log_cloudwatch_log_group = false
create_flow_log_cloudwatch_iam_role  = false
flow_log_destination_type = "cloud-watch-logs" (*)
flow_log_destination_arn  = "<ARN of an existing log group>"
```
*(\*) Valor padrão*

### VPC não tem acesso a Internet  
Se a vpc não acessar a internet, cria-se uma camada de intranet no lugar de uma camada publica.  
Para habilitar essa integração, é necessário passar os seguintes parâmetros:

```hcl
module "vpc" {
  source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"

  vpc_name     = "tf-test-vpc"
  organization = "xyzcorporation"
  acess_internet    = false
  azs          = ["us-west-2a", "us-west-2b", "us-west-2c"]
  cidr             = "10.181.0.0/16"
}

```

### Criação automatica do cidr das Subnets 

O módulo cria por padrão 3 camadas de redes e para cada uma dessas camadas, o módulo cria entre 2 à 3 subnets.Utilizando o cidr informado.Caso o cidr for menor que /24 ele cria 3 subnets para cada camada, onde o cidr da camda publica/intra é n+3, o da privada n+4 e a de dados n+5, é o final do cidr.A aws não consegue criar subnets para cidr maior que 28 então caso o cidr for maior que 24 e menor que 28, ele cria 2 subnets para cada camada, onde a camda publica tera o cidr com final /27 e as camada privada e a camada de dados terá o cidr com final /28

>O.B.S: Caso for criar uma vpc um cidr maior que /28, deve passar o `enable_auto_subnets = false` e se não ele irá dar error pois tentará cria as subnets para essa vpc.


### Subnets personalizadas

O módulo cria por padrão 3 camadas de redes e para cada uma dessas camadas, o módulo cria 3 subnets.Utilizando o cidr informado.O Exemplo abaixo mostra como desabilitar essa funcionalidade.
```hcl
module "manual_subnetting" {
  source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"

  vpc_name     = "tf-test-vpc"
  organization = "xyzcorporation"
  cidr         = "10.0.0.0/16"
  azs                 = ["us-west-2a", "us-west-2b"]

  # Manual subnetting
  enable_auto_subnets = false
  private_subnets     = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets      = ["10.0.3.0/24", "10.0.4.0/24"]
  data_subnets        = ["10.0.5.0/24", "10.0.6.0/24"]

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}
```

### O módulo permite criar vpc Endpoint

O módulo permite criar [vpc endpoint](https://docs.aws.amazon.com/vpc/latest/privatelink/vpc-endpoints.html), junto com a vpc, porém ele só permite criar os endpoints de `'Interface'`, será usado as subnets privadas e o security group da vpc.Pode ser criado no maximo 50 endpoints na mesma vpc.Exemplo abaixo:
```hcl
module "vpc_endpoint" {
  source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"

  vpc_name     = "tf-test-vpc"
  organization = "xyzcorporation"
  cidr         = "10.0.0.0/16"
  azs          = ["us-west-2a", "us-west-2b"]

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
  
  create_endpoint = true
  endpoints = {
    s3 = {
      # interface endpoint
      service             = "s3"
      tags                = { Name = "s3-vpc-endpoint" }
    },
    sns = {
      service    = "sns"
      tags       = { Name = "sns-vpc-endpoint" }
    }
  }
}
```
O módulo também permite criar o endpoint para vpcs já existente.Nesse caso pode ser criado os endpoint de `"Interface"` e `"Gateway"` , um grupo de subnets para ser adicionada a todos os endpoints, porém não pode ser feito isso ao criar a vpc.
>Importante: O endpoint só aceita uma subnet por az, caso for informado mais de uma subnets na mesma az ele dará o seguinte erro:
```
Error: Error updating VPC Endpoint: DuplicateSubnetsInSameZone: Found another VPC endpoint subnet in the availability zone of subnet-07179a883c7df374f. VPC endpoint subnets should be in different availability zones supported by the VPC endpoint service.
```
Exemplo:
```
module "only_endpoint" {
  source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"

  create_vpc = false
  
  create_endpoint = true
  vpc_id = "vpc-0e1d1208dd4b51f78"
  endpoint_subnet_ids = ["subnet-080a097adf2e78036"]
  endpoint_security_group_ids = ["sg-0bf46b726176e87b4"]
  endpoints = {
    s3 = {
      # interface endpoint
      service             = "s3"
      service_type    = "Interface"
      auto_accept         = false
      security_group_ids  = []
      private_dns_enabled = false
      tags                = { Name = "s3-vpc-endpoint" }
      policy              = null
    },
    dynamodb = {
      # gateway endpoint
      service         = "dynamodb"
      service_type    = "Gateway"
      auto_accept         = false
      
      route_table_ids = ["rtb-09f7ab7f70e1db8ed"]
      tags            = { Name = "dynamodb-vpc-endpoint" }
    },
  }
}
```