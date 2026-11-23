module "vpc" {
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
}
