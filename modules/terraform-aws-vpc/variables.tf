variable "azs" {
  description = "Lista de nomes ou IDs das zonas de disponibilidade na região"
  type        = list(string)
  default     = []
}

variable "create_vpc" {
  description = "Controla se a VPC deve ser criada (afeta quase todos os recursos)"
  type        = bool
  default     = true
}

variable "enable_auto_subnets" {
  description = "Se deve ou não criar automaticamente as sub-redes para a VPC."
  type        = bool
  default     = true
}

variable "cloudwatch_log_group_name" {
  description = "Nome do grupo de logs do CloudWatch a ser criado"
  type        = string
  default     = null
}

variable "enable_dns_hostnames" {
  description = "Deve ser true para habilitar nomes de host DNS na VPC"
  type        = bool
  default     = false
}

variable "enable_flow_log" {
  description = "Se deve ou não habilitar os VPC Flow Logs"
  type        = bool
  default     = true
}

variable "enable_nat_gateway" {
  description = "Deve ser true se você quiser provisionar NAT Gateways para cada uma das suas redes privadas"
  type        = bool
  default     = false
}

variable "enable_eks_config" {
  description = "Flag usada como condicional para configurar a VPC para as necessidades do EKS"
  type        = bool
  default     = false
}

variable "cluster_name" {
  description = "Nome do cluster a ser usado na configuração da VPC para o EKS"
  type        = string
  default     = ""
}

variable "flow_log_destination_arn" {
  description = "O ARN do grupo de logs do CloudWatch ou do bucket S3 para onde os VPC Flow Logs serão enviados. Se este ARN for um bucket S3, as permissões apropriadas precisam ser definidas na política desse bucket. Quando create_flow_log_cloudwatch_log_group estiver definido como false, este argumento deve ser fornecido."
  type        = string
  default     = null
}

variable "flow_log_traffic_type" {
  description = "O tipo de tráfego a ser capturado. Valores válidos: ACCEPT, REJECT, ALL."
  type        = string
  validation {
    condition     = contains(["ACCEPT", "REJECT", "ALL"], var.flow_log_traffic_type)
    error_message = "Valid values: ACCEPT, REJECT and ALL."
  }
  default = "ALL"
}

variable "flow_log_destination_type" {
  description = "Tipo de destino do flow log. Pode ser s3 ou cloud-watch-logs."
  type        = string
  validation {
    condition     = contains(["s3", "cloud-watch-logs"], var.flow_log_destination_type)
    error_message = "Valid values: s3 and cloud-watch-logs."
  }
  default = "cloud-watch-logs"
}

variable "public_subnets" {
  description = "Uma lista de sub-redes públicas dentro da VPC"
  type        = list(string)
  default     = []
}

variable "public_subnet_tags" {
  description = "Tags adicionais para as sub-redes públicas"
  type        = map(string)
  default     = {}
}

variable "private_subnets" {
  description = "Uma lista de sub-redes privadas dentro da VPC"
  type        = list(string)
  default     = []
}

variable "private_subnet_tags" {
  description = "Tags adicionais para as sub-redes privadas"
  type        = map(string)
  default     = {}
}

variable "organization" {
  description = "Define o nome da organização para fins semânticos"
  type        = string
  default     = ""
}

variable "single_nat_gateway" {
  description = "Deve ser true se você quiser provisionar um único NAT Gateway compartilhado entre todas as suas redes privadas"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Um mapa de tags para adicionar a todos os recursos"
  type        = map(string)
  default     = {}
}

variable "cidr" {
  description = "O bloco CIDR para a VPC. O valor padrão é um CIDR válido, mas não aceito pela AWS e deve ser sobrescrito"
  type        = string
  default     = ""
}

variable "vpc_name" {
  description = "Valor"
  type        = string
  default     = "my-vpc"
}

variable "flow_log_cloudwatch_log_group_name_prefix" {
  description = "Especifica o prefixo de nome do grupo de logs do CloudWatch para os VPC flow logs."
  type        = string
  default     = "/aws/vpc-flow-log/"
}

variable "flow_log_cloudwatch_log_group_retention_in_days" {
  description = "Especifica o número de dias que você deseja reter os eventos de log no grupo de logs especificado para os VPC flow logs."
  type        = number
  default     = null
}

variable "flow_log_cloudwatch_log_group_kms_key_id" {
  description = "O ARN da chave KMS a ser usada ao criptografar dados de log para os VPC flow logs."
  type        = string
  default     = null
}

variable "flow_log_max_aggregation_interval" {
  description = "O intervalo máximo de tempo durante o qual um fluxo de pacotes é capturado e agregado em um registro de flow log. Valores válidos: `60` segundos ou `600` segundos."
  type        = number
  default     = 600
}

variable "flow_log_cloudwatch_iam_role_arn" {
  description = "O ARN da role IAM usada para enviar flow logs para um grupo de logs do CloudWatch Logs. Quando flow_log_destination_arn estiver definido como o ARN do CloudWatch Logs, este argumento precisa ser fornecido."
  type        = string
  default     = null
}

variable "create_flow_log_cloudwatch_iam_role" {
  description = "Se deve criar uma role IAM para os VPC Flow Logs"
  type        = bool
  default     = true
}

variable "vpc_flow_log_tags" {
  description = "Tags adicionais para os VPC Flow Logs"
  type        = map(string)
  default     = {}
}

variable "create_flow_log_cloudwatch_log_group" {
  description = "Se deve criar um grupo de logs do CloudWatch para os VPC Flow Logs"
  type        = bool
  default     = true
}

variable "default_security_group_ingress" {
  description = "Lista de mapas de regras de entrada (ingress) a serem definidas no grupo de segurança padrão"
  type        = list(map(string))
  default     = [{}]
}

variable "default_security_group_egress" {
  description = "Lista de mapas de regras de saída (egress) a serem definidas no grupo de segurança padrão"
  type        = list(map(string))
  default     = [{}]
}

variable "default_security_group_tags" {
  description = "Tags adicionais para o grupo de segurança padrão"
  type        = map(string)
  default     = {}
}

variable "default_security_group_name" {
  description = "Nome a ser usado no grupo de segurança padrão"
  type        = string
  default     = null
}

variable "manage_default_security_group" {
  description = "Deve ser true para adotar e gerenciar o grupo de segurança padrão"
  type        = bool
  default     = true
}

variable "create_data_subnet_group" {
  description = "Controla se o grupo de sub-redes de dados deve ser criado (obs.: data_subnets também deve ser definido)"
  type        = bool
  default     = true
}

variable "data_inbound_acl_rules" {
  description = "Regras de ACL de rede de entrada das sub-redes de dados"
  type        = list(map(string))

  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    },
  ]
}

variable "data_outbound_acl_rules" {
  description = "Regras de ACL de rede de saída das sub-redes de dados"
  type        = list(map(string))

  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    },
  ]
}

variable "data_dedicated_network_acl" {
  description = "Se deve usar uma ACL de rede dedicada (não padrão) e regras personalizadas para as sub-redes de dados"
  type        = bool
  default     = false
}

variable "data_subnets" {
  description = "Uma lista de sub-redes de dados"
  type        = list(string)
  default     = []
}

variable "data_subnet_suffix" {
  description = "Sufixo a ser adicionado ao nome das sub-redes de dados"
  type        = string
  default     = "data"
}

variable "intra_outbound_acl_rules" {
  description = "ACLs de rede de saída das sub-redes intra"
  type        = list(map(string))

  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    },
  ]
}

variable "intra_inbound_acl_rules" {
  description = "ACLs de rede de entrada das sub-redes intra"
  type        = list(map(string))

  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    },
  ]
}

variable "intra_dedicated_network_acl" {
  description = "Se deve usar uma ACL de rede dedicada (não padrão) e regras personalizadas para as sub-redes intra"
  type        = bool
  default     = false
}

variable "intra_subnets" {
  description = "Uma lista de sub-redes intra"
  type        = list(string)
  default     = []
}

variable "intra_subnet_suffix" {
  description = "Sufixo a ser adicionado ao nome das sub-redes intra"
  type        = string
  default     = "intra"
}

variable "public_outbound_acl_rules" {
  description = "ACLs de rede de saída das sub-redes públicas"
  type        = list(map(string))

  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    },
  ]
}

variable "public_inbound_acl_rules" {
  description = "ACLs de rede de entrada das sub-redes públicas"
  type        = list(map(string))

  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    },
  ]
}

variable "public_dedicated_network_acl" {
  description = "Se deve usar uma ACL de rede dedicada (não padrão) e regras personalizadas para as sub-redes públicas"
  type        = bool
  default     = false
}

variable "data_subnet_tags" {
  description = "Tags adicionais para as sub-redes de dados"
  type        = map(string)
  default     = {}
}

variable "intra_subnet_tags" {
  description = "Tags adicionais para as sub-redes intra"
  type        = map(string)
  default     = {}
}

variable "public_subnet_suffix" {
  description = "Sufixo a ser adicionado ao nome das sub-redes públicas"
  type        = string
  default     = "public"
}

variable "private_inbound_acl_rules" {
  description = "ACLs de rede de entrada das sub-redes privadas"
  type        = list(map(string))

  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    },
  ]
}

variable "private_outbound_acl_rules" {
  description = "ACLs de rede de saída das sub-redes privadas"
  type        = list(map(string))

  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    },
  ]
}

variable "private_dedicated_network_acl" {
  description = "Se deve usar uma ACL de rede dedicada (não padrão) e regras personalizadas para as sub-redes privadas"
  type        = bool
  default     = false
}

variable "private_subnet_suffix" {
  description = "Sufixo a ser adicionado ao nome das sub-redes privadas"
  type        = string
  default     = "private"
}

variable "manage_default_network_acl" {
  description = "Deve ser true para adotar e gerenciar a ACL de Rede Padrão"
  type        = bool
  default     = false
}

variable "enable_dns_support" {
  description = "Deve ser true para habilitar o suporte a DNS na VPC"
  type        = bool
  default     = true
}

variable "one_nat_gateway_per_az" {
  description = "Deve ser true se você quiser apenas um NAT Gateway por zona de disponibilidade. Requer que `var.azs` esteja definido e que o número de `public_subnets` criadas seja maior ou igual ao número de zonas de disponibilidade especificadas em `var.azs`."
  type        = bool
  default     = false
}

variable "acess_internet" {
  description = "Se esta VPC acessa a internet. Quando `true`, cria sub-redes: public, private e/ou data. Quando `false`, cria sub-redes: private, intra e/ou data"
  type        = bool
  default     = true
}

variable "vpc_tags" {
  description = "Tags adicionais para a VPC"
  type        = map(string)
  default     = {}
}

variable "reuse_nat_ips" {
  description = "Deve ser true se você não quiser que EIPs sejam criados para seus NAT Gateways e, em vez disso, for informá-los por meio da variável 'external_nat_ip_ids'"
  type        = bool
  default     = false
}

variable "external_nat_ip_ids" {
  description = "Lista de IDs de EIP a serem atribuídos aos NAT Gateways (usado em combinação com reuse_nat_ips)"
  type        = list(string)
  default     = []
}

variable "create_endpoint" {
  description = "Se deve habilitar o VPC Endpoint"
  type        = bool
  default     = false
}

variable "vpc_id" {
  description = "O ID da VPC na qual o endpoint será usado"
  type        = string
  default     = null
}

variable "endpoints" {
  description = "Um mapa de endpoints de interface e/ou gateway contendo suas propriedades e configurações"
  type        = any
  default     = {}
}

variable "endpoint_security_group_ids" {
  description = "IDs padrão dos grupos de segurança a serem associados aos VPC endpoints"
  type        = list(string)
  default     = []
}

variable "endpoint_subnet_ids" {
  description = "IDs padrão das sub-redes a serem associadas aos VPC endpoints"
  type        = list(string)
  default     = []
}

variable "vpc_endpoint_tags" {
  description = "Tags adicionais para os VPC Endpoints"
  type        = map(string)
  default     = {}
}

variable "timeouts_endpoint" {
  description = "Define o tempo limite máximo para criar, atualizar e excluir recursos de VPC endpoint"
  type        = map(string)
  default     = {}
}