# terraform-aws-vpc    

Este módulo provê uma VPC e subnets públicas e privadas com os recursos específicados.

**Atenção:** o security group `default` não terá regras de ingress ***e*** egress por padrão. Contudo, se `manage_default_security_group = false`, será criada uma regra de ingress que permite tráfego vindo do próprio sg, e uma de egress que permite saída para qualquer destino.

# Uso    

O exemplo abaixo demonstra o uso do módulo sem integrações. É criada uma VPC com 3 subnets para a camada pública,  3 subnets para a camada privada e 3 subnets para a camada de dado em 3 AZs distintas contendo uma única NAT Gateway.

```hcl
module "vpc" {
  source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"

  vpc_name           = "tf-test-vpc"
  organization       = "xyzcorporation"
  cidr               = "10.0.0.0/16"
  azs                = ["us-west-2a", "us-west-2b", "us-west-2c"]
  single_nat_gateway = true
  enable_nat_gateway = true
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

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement_terraform) | >= 0.14.9 |
| <a name="requirement_aws"></a> [aws](#requirement_aws) | >= 3.38 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider_aws) | >= 3.38 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_vpc"></a> [vpc](#module_vpc) | terraform-aws-modules/vpc/aws | ~> 3.0 |

## Resources

| Name | Type |
|------|------|
| [aws_vpc_endpoint.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc_endpoint) | resource |
| [aws_vpc_endpoint_service.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/vpc_endpoint_service) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_acess_internet"></a> [acess_internet](#input_acess_internet) | This vpc access a internet.When `true` create subnets: public, private and/or data.When `false` create subnets: private, intra and/or data | `bool` | `true` | no |
| <a name="input_azs"></a> [azs](#input_azs) | A list of availability zones names or ids in the region | `list(string)` | `[]` | no |
| <a name="input_cidr"></a> [cidr](#input_cidr) | The CIDR block for the VPC. Default value is a valid CIDR, but not acceptable by AWS and should be overridden | `string` | `""` | no |
| <a name="input_cloudwatch_log_group_name"></a> [cloudwatch_log_group_name](#input_cloudwatch_log_group_name) | Name of the Cloudwatch log group to be created | `string` | `null` | no |
| <a name="input_cluster_name"></a> [cluster_name](#input_cluster_name) | Cluster name to be used for eks's vpc configuration | `string` | `""` | no |
| <a name="input_create_data_subnet_group"></a> [create_data_subnet_group](#input_create_data_subnet_group) | Controls if data subnet group should be created (n.b. data_subnets must also be set) | `bool` | `true` | no |
| <a name="input_create_endpoint"></a> [create_endpoint](#input_create_endpoint) | Whether to enable VPC Endpoint | `bool` | `false` | no |
| <a name="input_create_flow_log_cloudwatch_iam_role"></a> [create_flow_log_cloudwatch_iam_role](#input_create_flow_log_cloudwatch_iam_role) | Whether to create IAM role for VPC Flow Logs | `bool` | `true` | no |
| <a name="input_create_flow_log_cloudwatch_log_group"></a> [create_flow_log_cloudwatch_log_group](#input_create_flow_log_cloudwatch_log_group) | Whether to create CloudWatch log group for VPC Flow Logs | `bool` | `true` | no |
| <a name="input_create_vpc"></a> [create_vpc](#input_create_vpc) | Controls if VPC should be created (it affects almost all resources) | `bool` | `true` | no |
| <a name="input_data_dedicated_network_acl"></a> [data_dedicated_network_acl](#input_data_dedicated_network_acl) | Whether to use dedicated network ACL (not default) and custom rules for data subnets | `bool` | `false` | no |
| <a name="input_data_inbound_acl_rules"></a> [data_inbound_acl_rules](#input_data_inbound_acl_rules) | data subnets inbound network ACL rules | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| <a name="input_data_outbound_acl_rules"></a> [data_outbound_acl_rules](#input_data_outbound_acl_rules) | data subnets outbound network ACL rules | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| <a name="input_data_subnet_suffix"></a> [data_subnet_suffix](#input_data_subnet_suffix) | Suffix to append to data subnets name | `string` | `"data"` | no |
| <a name="input_data_subnet_tags"></a> [data_subnet_tags](#input_data_subnet_tags) | Additional tags for the data subnets | `map(string)` | `{}` | no |
| <a name="input_data_subnets"></a> [data_subnets](#input_data_subnets) | A list of data subnets | `list(string)` | `[]` | no |
| <a name="input_default_security_group_egress"></a> [default_security_group_egress](#input_default_security_group_egress) | List of maps of egress rules to set on the default security group | `list(map(string))` | <pre>[<br>  {}<br>]</pre> | no |
| <a name="input_default_security_group_ingress"></a> [default_security_group_ingress](#input_default_security_group_ingress) | List of maps of ingress rules to set on the default security group | `list(map(string))` | <pre>[<br>  {}<br>]</pre> | no |
| <a name="input_default_security_group_name"></a> [default_security_group_name](#input_default_security_group_name) | Name to be used on the default security group | `string` | `null` | no |
| <a name="input_default_security_group_tags"></a> [default_security_group_tags](#input_default_security_group_tags) | Additional tags for the default security group | `map(string)` | `{}` | no |
| <a name="input_enable_auto_subnets"></a> [enable_auto_subnets](#input_enable_auto_subnets) | Whether or not to create automatic the subnets to the vpc. | `bool` | `true` | no |
| <a name="input_enable_dns_hostnames"></a> [enable_dns_hostnames](#input_enable_dns_hostnames) | Should be true to enable DNS hostnames in the VPC | `bool` | `false` | no |
| <a name="input_enable_dns_support"></a> [enable_dns_support](#input_enable_dns_support) | Should be true to enable DNS support in the VPC | `bool` | `true` | no |
| <a name="input_enable_eks_config"></a> [enable_eks_config](#input_enable_eks_config) | Flag used as conditional to configure vpc for eks needs | `bool` | `false` | no |
| <a name="input_enable_flow_log"></a> [enable_flow_log](#input_enable_flow_log) | Whether or not to enable VPC Flow Logs | `bool` | `true` | no |
| <a name="input_enable_nat_gateway"></a> [enable_nat_gateway](#input_enable_nat_gateway) | Should be true if you want to provision NAT Gateways for each of your private networks | `bool` | `false` | no |
| <a name="input_endpoint_security_group_ids"></a> [endpoint_security_group_ids](#input_endpoint_security_group_ids) | Default security group IDs to associate with the VPC endpoints | `list(string)` | `[]` | no |
| <a name="input_endpoint_subnet_ids"></a> [endpoint_subnet_ids](#input_endpoint_subnet_ids) | Default subnets IDs to associate with the VPC endpoints | `list(string)` | `[]` | no |
| <a name="input_endpoints"></a> [endpoints](#input_endpoints) | A map of interface and/or gateway endpoints containing their properties and configurations | `any` | `{}` | no |
| <a name="input_external_nat_ip_ids"></a> [external_nat_ip_ids](#input_external_nat_ip_ids) | List of EIP IDs to be assigned to the NAT Gateways (used in combination with reuse_nat_ips) | `list(string)` | `[]` | no |
| <a name="input_flow_log_cloudwatch_iam_role_arn"></a> [flow_log_cloudwatch_iam_role_arn](#input_flow_log_cloudwatch_iam_role_arn) | The ARN for the IAM role that's used to post flow logs to a CloudWatch Logs log group. When flow_log_destination_arn is set to ARN of Cloudwatch Logs, this argument needs to be provided. | `string` | `null` | no |
| <a name="input_flow_log_cloudwatch_log_group_kms_key_id"></a> [flow_log_cloudwatch_log_group_kms_key_id](#input_flow_log_cloudwatch_log_group_kms_key_id) | The ARN of the KMS Key to use when encrypting log data for VPC flow logs. | `string` | `null` | no |
| <a name="input_flow_log_cloudwatch_log_group_name_prefix"></a> [flow_log_cloudwatch_log_group_name_prefix](#input_flow_log_cloudwatch_log_group_name_prefix) | Specifies the name prefix of CloudWatch Log Group for VPC flow logs. | `string` | `"/aws/vpc-flow-log/"` | no |
| <a name="input_flow_log_cloudwatch_log_group_retention_in_days"></a> [flow_log_cloudwatch_log_group_retention_in_days](#input_flow_log_cloudwatch_log_group_retention_in_days) | Specifies the number of days you want to retain log events in the specified log group for VPC flow logs. | `number` | `null` | no |
| <a name="input_flow_log_destination_arn"></a> [flow_log_destination_arn](#input_flow_log_destination_arn) | The ARN of the CloudWatch log group or S3 bucket where VPC Flow Logs will be pushed. If this ARN is a S3 bucket the appropriate permissions need to be set on that bucket's policy. When create_flow_log_cloudwatch_log_group is set to false this argument must be provided. | `string` | `null` | no |
| <a name="input_flow_log_destination_type"></a> [flow_log_destination_type](#input_flow_log_destination_type) | Type of flow log destination. Can be s3 or cloud-watch-logs. | `string` | `"cloud-watch-logs"` | no |
| <a name="input_flow_log_max_aggregation_interval"></a> [flow_log_max_aggregation_interval](#input_flow_log_max_aggregation_interval) | The maximum interval of time during which a flow of packets is captured and aggregated into a flow log record. Valid Values: `60` seconds or `600` seconds. | `number` | `600` | no |
| <a name="input_flow_log_traffic_type"></a> [flow_log_traffic_type](#input_flow_log_traffic_type) | The type of traffic to capture. Valid values: ACCEPT, REJECT, ALL. | `string` | `"ALL"` | no |
| <a name="input_intra_dedicated_network_acl"></a> [intra_dedicated_network_acl](#input_intra_dedicated_network_acl) | Whether to use dedicated network ACL (not default) and custom rules for intra subnets | `bool` | `false` | no |
| <a name="input_intra_inbound_acl_rules"></a> [intra_inbound_acl_rules](#input_intra_inbound_acl_rules) | Intra subnets inbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| <a name="input_intra_outbound_acl_rules"></a> [intra_outbound_acl_rules](#input_intra_outbound_acl_rules) | Intra subnets outbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| <a name="input_intra_subnet_suffix"></a> [intra_subnet_suffix](#input_intra_subnet_suffix) | Suffix to append to intra subnets name | `string` | `"intra"` | no |
| <a name="input_intra_subnet_tags"></a> [intra_subnet_tags](#input_intra_subnet_tags) | Additional tags for the intra subnets | `map(string)` | `{}` | no |
| <a name="input_intra_subnets"></a> [intra_subnets](#input_intra_subnets) | A list of intra subnets | `list(string)` | `[]` | no |
| <a name="input_manage_default_network_acl"></a> [manage_default_network_acl](#input_manage_default_network_acl) | Should be true to adopt and manage Default Network ACL | `bool` | `false` | no |
| <a name="input_manage_default_security_group"></a> [manage_default_security_group](#input_manage_default_security_group) | Should be true to adopt and manage default security group | `bool` | `true` | no |
| <a name="input_one_nat_gateway_per_az"></a> [one_nat_gateway_per_az](#input_one_nat_gateway_per_az) | Should be true if you want only one NAT Gateway per availability zone. Requires `var.azs` to be set, and the number of `public_subnets` created to be greater than or equal to the number of availability zones specified in `var.azs`. | `bool` | `false` | no |
| <a name="input_organization"></a> [organization](#input_organization) | Set organization name for semantic purpose | `string` | `""` | no |
| <a name="input_private_dedicated_network_acl"></a> [private_dedicated_network_acl](#input_private_dedicated_network_acl) | Whether to use dedicated network ACL (not default) and custom rules for private subnets | `bool` | `false` | no |
| <a name="input_private_inbound_acl_rules"></a> [private_inbound_acl_rules](#input_private_inbound_acl_rules) | Private subnets inbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| <a name="input_private_outbound_acl_rules"></a> [private_outbound_acl_rules](#input_private_outbound_acl_rules) | Private subnets outbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| <a name="input_private_subnet_suffix"></a> [private_subnet_suffix](#input_private_subnet_suffix) | Suffix to append to private subnets name | `string` | `"private"` | no |
| <a name="input_private_subnet_tags"></a> [private_subnet_tags](#input_private_subnet_tags) | Additional tags for the private subnets | `map(string)` | `{}` | no |
| <a name="input_private_subnets"></a> [private_subnets](#input_private_subnets) | A list of private subnets inside the VPC | `list(string)` | `[]` | no |
| <a name="input_public_dedicated_network_acl"></a> [public_dedicated_network_acl](#input_public_dedicated_network_acl) | Whether to use dedicated network ACL (not default) and custom rules for public subnets | `bool` | `false` | no |
| <a name="input_public_inbound_acl_rules"></a> [public_inbound_acl_rules](#input_public_inbound_acl_rules) | Public subnets inbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| <a name="input_public_outbound_acl_rules"></a> [public_outbound_acl_rules](#input_public_outbound_acl_rules) | Public subnets outbound network ACLs | `list(map(string))` | <pre>[<br>  {<br>    "cidr_block": "0.0.0.0/0",<br>    "from_port": 0,<br>    "protocol": "-1",<br>    "rule_action": "allow",<br>    "rule_number": 100,<br>    "to_port": 0<br>  }<br>]</pre> | no |
| <a name="input_public_subnet_suffix"></a> [public_subnet_suffix](#input_public_subnet_suffix) | Suffix to append to public subnets name | `string` | `"public"` | no |
| <a name="input_public_subnet_tags"></a> [public_subnet_tags](#input_public_subnet_tags) | Additional tags for the public subnets | `map(string)` | `{}` | no |
| <a name="input_public_subnets"></a> [public_subnets](#input_public_subnets) | A list of public subnets inside the VPC | `list(string)` | `[]` | no |
| <a name="input_reuse_nat_ips"></a> [reuse_nat_ips](#input_reuse_nat_ips) | Should be true if you don't want EIPs to be created for your NAT Gateways and will instead pass them in via the 'external_nat_ip_ids' variable | `bool` | `false` | no |
| <a name="input_single_nat_gateway"></a> [single_nat_gateway](#input_single_nat_gateway) | Should be true if you want to provision a single shared NAT Gateway across all of your private networks | `bool` | `false` | no |
| <a name="input_tags"></a> [tags](#input_tags) | A map of tags to add to all resources | `map(string)` | `{}` | no |
| <a name="input_timeouts_endpoint"></a> [timeouts_endpoint](#input_timeouts_endpoint) | Define maximum timeout for creating, updating, and deleting VPC endpoint resources | `map(string)` | `{}` | no |
| <a name="input_vpc_endpoint_tags"></a> [vpc_endpoint_tags](#input_vpc_endpoint_tags) | Additional tags for the VPC Endpoints | `map(string)` | `{}` | no |
| <a name="input_vpc_flow_log_tags"></a> [vpc_flow_log_tags](#input_vpc_flow_log_tags) | Additional tags for the VPC Flow Logs | `map(string)` | `{}` | no |
| <a name="input_vpc_id"></a> [vpc_id](#input_vpc_id) | The ID of the VPC in which the endpoint will be used | `string` | `null` | no |
| <a name="input_vpc_name"></a> [vpc_name](#input_vpc_name) | value | `string` | `"my-vpc"` | no |
| <a name="input_vpc_tags"></a> [vpc_tags](#input_vpc_tags) | Additional tags for the VPC | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_azs"></a> [azs](#output_azs) | A list of availability zones specified as argument to this module |
| <a name="output_cgw_arns"></a> [cgw_arns](#output_cgw_arns) | List of ARNs of Customer Gateway |
| <a name="output_cgw_ids"></a> [cgw_ids](#output_cgw_ids) | List of IDs of Customer Gateway |
| <a name="output_data_internet_gateway_route_id"></a> [data_internet_gateway_route_id](#output_data_internet_gateway_route_id) | ID of the data internet gateway route. |
| <a name="output_data_ipv6_egress_route_id"></a> [data_ipv6_egress_route_id](#output_data_ipv6_egress_route_id) | ID of the data IPv6 egress route. |
| <a name="output_data_nat_gateway_route_ids"></a> [data_nat_gateway_route_ids](#output_data_nat_gateway_route_ids) | List of IDs of the data nat gateway route. |
| <a name="output_data_route_table_association_ids"></a> [data_route_table_association_ids](#output_data_route_table_association_ids) | List of IDs of the data route table association |
| <a name="output_data_route_table_ids"></a> [data_route_table_ids](#output_data_route_table_ids) | List of IDs of data route tables |
| <a name="output_data_subnet_arns"></a> [data_subnet_arns](#output_data_subnet_arns) | List of ARNs of data subnets |
| <a name="output_data_subnet_group"></a> [data_subnet_group](#output_data_subnet_group) | ID of data subnet group |
| <a name="output_data_subnet_group_name"></a> [data_subnet_group_name](#output_data_subnet_group_name) | Name of data subnet group.This subnet group name is the same name this vpc. |
| <a name="output_data_subnets"></a> [data_subnets](#output_data_subnets) | List of IDs of data subnets |
| <a name="output_data_subnets_cidr_blocks"></a> [data_subnets_cidr_blocks](#output_data_subnets_cidr_blocks) | List of cidr_blocks of data subnets |
| <a name="output_default_security_group_id"></a> [default_security_group_id](#output_default_security_group_id) | The ID of the security group created by default on VPC creation |
| <a name="output_default_vpc_default_network_acl_id"></a> [default_vpc_default_network_acl_id](#output_default_vpc_default_network_acl_id) | The ID of the default network ACL of the Default VPC |
| <a name="output_default_vpc_default_route_table_id"></a> [default_vpc_default_route_table_id](#output_default_vpc_default_route_table_id) | The ID of the default route table of the Default VPC |
| <a name="output_default_vpc_default_security_group_id"></a> [default_vpc_default_security_group_id](#output_default_vpc_default_security_group_id) | The ID of the security group created by default on Default VPC creation |
| <a name="output_default_vpc_enable_dns_support"></a> [default_vpc_enable_dns_support](#output_default_vpc_enable_dns_support) | Whether or not the Default VPC has DNS support |
| <a name="output_egress_only_internet_gateway_id"></a> [egress_only_internet_gateway_id](#output_egress_only_internet_gateway_id) | The ID of the egress only Internet Gateway |
| <a name="output_endpoints"></a> [endpoints](#output_endpoints) | Array containing the full resource object and attributes for all endpoints created |
| <a name="output_igw_arn"></a> [igw_arn](#output_igw_arn) | The ARN of the Internet Gateway |
| <a name="output_igw_id"></a> [igw_id](#output_igw_id) | The ID of the Internet Gateway |
| <a name="output_intra_route_table_association_ids"></a> [intra_route_table_association_ids](#output_intra_route_table_association_ids) | List of IDs of the intra route table association |
| <a name="output_intra_route_table_ids"></a> [intra_route_table_ids](#output_intra_route_table_ids) | List of IDs of intra route tables |
| <a name="output_intra_subnet_arns"></a> [intra_subnet_arns](#output_intra_subnet_arns) | List of ARNs of intra subnets |
| <a name="output_intra_subnets"></a> [intra_subnets](#output_intra_subnets) | List of IDs of intra subnets |
| <a name="output_intra_subnets_cidr_blocks"></a> [intra_subnets_cidr_blocks](#output_intra_subnets_cidr_blocks) | List of cidr_blocks of intra subnets |
| <a name="output_natgw_ids"></a> [natgw_ids](#output_natgw_ids) | List of NAT Gateway IDs |
| <a name="output_private_ipv6_egress_route_ids"></a> [private_ipv6_egress_route_ids](#output_private_ipv6_egress_route_ids) | List of IDs of the ipv6 egress route. |
| <a name="output_private_nat_gateway_route_ids"></a> [private_nat_gateway_route_ids](#output_private_nat_gateway_route_ids) | List of IDs of the private nat gateway route. |
| <a name="output_private_route_table_association_ids"></a> [private_route_table_association_ids](#output_private_route_table_association_ids) | List of IDs of the private route table association |
| <a name="output_private_route_table_ids"></a> [private_route_table_ids](#output_private_route_table_ids) | List of IDs of private route tables |
| <a name="output_private_subnet_arns"></a> [private_subnet_arns](#output_private_subnet_arns) | List of ARNs of private subnets |
| <a name="output_private_subnets"></a> [private_subnets](#output_private_subnets) | List of IDs of private subnets |
| <a name="output_private_subnets_cidr_blocks"></a> [private_subnets_cidr_blocks](#output_private_subnets_cidr_blocks) | List of cidr_blocks of private subnets |
| <a name="output_public_internet_gateway_ipv6_route_id"></a> [public_internet_gateway_ipv6_route_id](#output_public_internet_gateway_ipv6_route_id) | ID of the IPv6 internet gateway route. |
| <a name="output_public_internet_gateway_route_id"></a> [public_internet_gateway_route_id](#output_public_internet_gateway_route_id) | ID of the internet gateway route. |
| <a name="output_public_route_table_association_ids"></a> [public_route_table_association_ids](#output_public_route_table_association_ids) | List of IDs of the public route table association |
| <a name="output_public_route_table_ids"></a> [public_route_table_ids](#output_public_route_table_ids) | List of IDs of public route tables |
| <a name="output_public_subnet_arns"></a> [public_subnet_arns](#output_public_subnet_arns) | List of ARNs of public subnets |
| <a name="output_public_subnets"></a> [public_subnets](#output_public_subnets) | List of IDs of public subnets |
| <a name="output_public_subnets_cidr_blocks"></a> [public_subnets_cidr_blocks](#output_public_subnets_cidr_blocks) | List of cidr_blocks of public subnets |
| <a name="output_this_customer_gateway"></a> [this_customer_gateway](#output_this_customer_gateway) | Map of Customer Gateway attributes |
| <a name="output_vgw_arn"></a> [vgw_arn](#output_vgw_arn) | The ARN of the VPN Gateway |
| <a name="output_vgw_id"></a> [vgw_id](#output_vgw_id) | The ID of the VPN Gateway |
| <a name="output_vpc_arn"></a> [vpc_arn](#output_vpc_arn) | The ARN of the VPC |
| <a name="output_vpc_cidr_block"></a> [vpc_cidr_block](#output_vpc_cidr_block) | The CIDR block of the VPC |
| <a name="output_vpc_enable_dns_hostnames"></a> [vpc_enable_dns_hostnames](#output_vpc_enable_dns_hostnames) | Whether or not the VPC has DNS hostname support |
| <a name="output_vpc_flow_log_cloudwatch_iam_role_arn"></a> [vpc_flow_log_cloudwatch_iam_role_arn](#output_vpc_flow_log_cloudwatch_iam_role_arn) | The ARN of the IAM role used when pushing logs to Cloudwatch log group |
| <a name="output_vpc_flow_log_destination_arn"></a> [vpc_flow_log_destination_arn](#output_vpc_flow_log_destination_arn) | The ARN of the destination for VPC Flow Logs |
| <a name="output_vpc_flow_log_destination_type"></a> [vpc_flow_log_destination_type](#output_vpc_flow_log_destination_type) | The type of the destination for VPC Flow Logs |
| <a name="output_vpc_flow_log_id"></a> [vpc_flow_log_id](#output_vpc_flow_log_id) | The ID of the Flow Log resource |
| <a name="output_vpc_id"></a> [vpc_id](#output_vpc_id) | The ID of the VPC |
| <a name="output_vpc_main_route_table_id"></a> [vpc_main_route_table_id](#output_vpc_main_route_table_id) | The ID of the main route table associated with this VPC |
| <a name="output_vpc_name"></a> [vpc_name](#output_vpc_name) | The name of the VPC specified as argument to this module |
| <a name="output_vpc_owner_id"></a> [vpc_owner_id](#output_vpc_owner_id) | The ID of the AWS account that owns the VPC |
