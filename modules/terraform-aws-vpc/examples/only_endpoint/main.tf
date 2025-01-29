data "aws_vpc" "selected" {
  filter {
    name   = "tag:Name"
    values = ["tf-test-vpc"] # insert values here
  }
}

data "aws_subnets" "selected_private" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.selected.id]
  }
  filter {
    name   = "tag:Name"
    values = ["*private*"] # insert values here
  }
  filter {
    name   = "availability-zone"
    values = ["us-west-2a"] # insert values here
  }
}

data "aws_subnets" "selected_data" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.selected.id]
  }
  filter {
    name   = "tag:Name"
    values = ["*data*"] # insert values here
  }
  filter {
    name   = "availability-zone"
    values = ["us-west-2b"] # insert values here
  }
}

data "aws_route_tables" "selected_private" {
  vpc_id = data.aws_vpc.selected.id

  filter {
    name   = "tag:Name"
    values = ["*private*"] # insert values here
  }

}

data "aws_security_groups" "selected" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.selected.id]
  }
}

module "only_endpoint" {
  # source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"
  source     = "../../"
  create_vpc = false

  create_endpoint             = true
  vpc_id                      = data.aws_vpc.selected.id
  endpoint_subnet_ids         = [data.aws_subnets.selected_private.ids[0]]
  endpoint_security_group_ids = data.aws_security_groups.selected.ids
  endpoints = {
    s3 = {
      # interface endpoint
      service      = "s3"
      service_type = "Interface"
      tags         = { Name = "s3-vpc-endpoint" }
      policy       = <<POLICY
  {
    "Statement": [
        {
            "Action": ["s3:ListAllMyBuckets"],
            "Effect": "Allow",
            "Resource": "*",
            "Principal": "*"
        },
        {
            "Action"   :  [
                "s3:PutObject",
                "s3:GetObject"
              ],
            "Effect"   :  "Allow",
            "Resource" :  "*",
            "Principal": "*"
        }
    ]
  }
POLICY
    },
    dynamodb = {
      # gateway endpoint
      service         = "dynamodb"
      service_type    = "Gateway"
      route_table_ids = data.aws_route_tables.selected_private.ids
      tags            = { Name = "dynamodb-vpc-endpoint" }
    },
    sns = {
      service      = "sns"
      service_type = "Interface"
      subnet_ids   = [data.aws_subnets.selected_data.ids[0]]
      tags         = { Name = "sns-vpc-endpoint" }
    },
    sqs = {
      service             = "sqs"
      service_type        = "Interface"
      private_dns_enabled = false
      tags                = { Name = "sqs-vpc-endpoint" }
    },
  }
}
