module "manual_subnetting" {
  source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"

  vpc_name     = "tf-test-vpc"
  organization = "xyzcorporation"
  cidr         = "10.0.0.0/16"
  azs          = var.azs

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
