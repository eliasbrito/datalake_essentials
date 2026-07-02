################################################################################
# DATA SOURCES
################################################################################
# Busca as zonas de disponibilidade da região automaticamente
data "aws_availability_zones" "available" {
  state = "available"
}

################################################################################
# CRIAÇÃO CONDICIONAL DE REDE (APENAS SE create_vpc = true)
################################################################################

resource "aws_vpc" "this" {
  count                = var.create_vpc ? 1 : 0
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "vpc-${terraform.workspace}-${var.project_name}"
  }
}

# Subnets Públicas (Multi-AZ) - Para NAT Gateways e Load Balancers
resource "aws_subnet" "public" {
  count                   = var.create_vpc ? 2 : 0
  vpc_id                  = aws_vpc.this[0].id
  cidr_block              = var.public_subnets_cidr[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "subnet-${terraform.workspace}-public-${data.aws_availability_zones.available.names[count.index]}"
  }
}

# Subnets Privadas (Multi-AZ) - Seguras para Bancos de Dados e Robôs
resource "aws_subnet" "private" {
  count             = var.create_vpc ? 2 : 0
  vpc_id            = aws_vpc.this[0].id
  cidr_block        = var.private_subnets_cidr[count.index]
  availability_zone = data.aws_availability_zones.available.names[count.index]

  tags = {
    Name = "subnet-${terraform.workspace}-private-${data.aws_availability_zones.available.names[count.index]}"
  }
}

resource "aws_internet_gateway" "this" {
  count  = var.create_vpc ? 1 : 0
  vpc_id = aws_vpc.this[0].id

  tags = {
    Name = "igw-${terraform.workspace}-${var.project_name}"
  }
}

resource "aws_eip" "nat" {
  count      = var.create_vpc ? 1 : 0
  domain     = "vpc"
  depends_on = [aws_internet_gateway.this]

  tags = {
    Name = "eip-${terraform.workspace}-nat"
  }
}

# NAT Gateway único na AZ primária (Pilar de Otimização de Custos)
resource "aws_nat_gateway" "this" {
  count         = var.create_vpc ? 1 : 0
  allocation_id = aws_eip.nat[0].id
  subnet_id     = aws_subnet.public[0].id

  tags = {
    Name = "nat-${terraform.workspace}-${var.project_name}"
  }
}

resource "aws_route_table" "public" {
  count  = var.create_vpc ? 1 : 0
  vpc_id = aws_vpc.this[0].id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this[0].id
  }

  tags = {
    Name = "rt-${terraform.workspace}-public"
  }
}

resource "aws_route_table" "private" {
  count  = var.create_vpc ? 1 : 0
  vpc_id = aws_vpc.this[0].id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.this[0].id
  }

  tags = {
    Name = "rt-${terraform.workspace}-private"
  }
}

resource "aws_route_table_association" "public" {
  count          = var.create_vpc ? 2 : 0
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public[0].id
}

resource "aws_route_table_association" "private" {
  count          = var.create_vpc ? 2 : 0
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private[0].id
}

################################################################################
# PARAMETER STORE OUTPUTS (A Ponte Mágica da Camada)
################################################################################

# Salva o VPC ID (seja o recém criado ou o existente do cliente)
resource "aws_ssm_parameter" "vpc_id" {
  name  = "/${terraform.workspace}/network/vpc/id"
  type  = "String"
  value = var.create_vpc ? aws_vpc.this[0].id : var.existing_vpc_id
}

# Salva a Subnet Privada 0 (AZ A)
resource "aws_ssm_parameter" "subnet_private_0" {
  name  = "/${terraform.workspace}/network/subnets/private/0"
  type  = "String"
  value = var.create_vpc ? aws_subnet.private[0].id : var.existing_private_subnet_ids[0]
}

# Salva a Subnet Privada 1 (AZ B)
resource "aws_ssm_parameter" "subnet_private_1" {
  name  = "/${terraform.workspace}/network/subnets/private/1"
  type  = "String"
  value = var.create_vpc ? aws_subnet.private[1].id : var.existing_private_subnet_ids[1]
}