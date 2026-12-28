module "vpc_endpoint" {
  # source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"
  source       = "../../"
  vpc_name     = "tf-test-vpc"
  organization = "xyzcorporation"
  cidr         = "10.0.0.0/16"
  azs          = var.azs

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
  create_endpoint = true
  endpoints = {
    s3 = {
      # interface endpoint
      service = "s3"
      tags    = { Name = "s3-vpc-endpoint" }
    },
    sns = {
      service = "sns"
      tags    = { Name = "sns-vpc-endpoint" }
    }
  }
}
