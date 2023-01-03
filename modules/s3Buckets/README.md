## Amazon S3
This module is responsible for creating the s3 buckets, the resources created are:

* Raw bucket
* Cleaned bucket
* Curated bucket
* Logging bucket
* Support bucket
* Parameter store

#### Observation:
Bucket names are composed as follows:

`OrganizationName-BucketPrefix-AwsRegion-AccountID-Environment`

The environment and organization name are populated in the workspace module.

#### Terraform example:
`bucket = "${module.workspace.organization}-${var.logging_bucket_prefix}-${var.aws_region}-${data.aws_caller_identity.current.account_id}-${module.workspace.environment}"`


The module consists of the following parameters:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| aws_region | AWS Region for deployment | `string` | `us-east-1` |
| logging_bucket_prefix | Logging bucket name | `string` | `sal` |
| support_bucket_prefix | Support bucket name | `string` | `support` |
| raw_bucket_prefix | Raw bucket name | `string` | `raw` |
| cleaned_bucket_prefix | Cleaned bucket name | `string` | `cleaned` |
| curated_bucket_prefix | Curated bucket name | `string` | `curated` |
| support_enable_versioning | Curated bucket name | `string` | `Enabled` |
| raw_enable_versioning | Curated bucket name | `string` | `Enabled` |
| cleaned_enable_versioning | Curated bucket name | `string` | `Enabled` |
| curated_enable_versioning | Curated bucket name | `string` | `Enabled` |