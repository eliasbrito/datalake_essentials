module "s3-log-bucket" {
  source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-s3-logs.git?ref=v1.3.0"
  # Important: module not related to "terraform-aws-vpc".
  # Refer to the corresponding docs for further info.

  bucket        = "xyzcorporation-log-bucket-123"
  force_destroy = true
}

module "common_options" {
  # source = "git@gitlab.com:solvimm/terraform-templates/terraform-aws-vpc?ref=v5.0.0"
  source       = "../../"
  vpc_name     = "tf-test-vpc"
  organization = "xyzcorporation"
  cidr         = "10.0.0.0/16"
  azs          = var.azs
  # We also want to store flow logs in an S3 bucket
  flow_log_destination_type            = "s3"
  create_flow_log_cloudwatch_log_group = false                                             # default = true
  flow_log_destination_arn             = module.s3-log-bucket.generated_arns["log_bucket"] # default = null

  #
  # Refer to README.md for more options
  #                                                               
  create_endpoint = true # default = false
  endpoints = {          # default = {}
    s3 = {
      # interface endpoint
      service = "s3"
      tags    = { Name = "s3-vpc-endpoint" }
    }
  }
  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}