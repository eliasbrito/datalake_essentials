# Data Lake Template #

# Storage Layer
The Storage Layer is comprised of the Database Migration Service, Amazon S3, AWS Glue Crawler and Amazon DynamoDB.
## Modules
### Database Migration Service (DMS)
This module is responsible for creating the DMS, the resources created are:

* Source endpoint
* Target endpoint
* DMS Subnet Group
* Replication Instance
* Replication Task

The module consists of the following parameters:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| env | Environment short name | `string` | `""` |
| environment | Environment full name | `string` | `""` |
| same\_account | Must be true if the VPC's are in the same account | `bool` | `true` |
| same\_region |  Must be true if the VPC's are in the same region | `bool` | `true` |
| aws\_region | The AWS region from requester to work in | `string` | `""` |
| requester\_vpc_name | Requester VPC Name | `string` | `""` |
| accepter\_vpc\_name | Accepter VPC Name used in same account configuration | `string` | `""` |

### Amazon S3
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


### AWS Glue Crawler
This module is responsible for creating the crawlers, the resources created are:

* Cleaned crawler
* Cleaned database
* Curated crawler
* Curated database
* Role and Policy for cleaned and curated
* Parameter store

#### Observation
The name of the database, crawler, roles and policies have an `Environment` at the end of the name.

This environment is populated by the workspace module.

#### Terraform example:
`"${var.cleaned_crawler_database}_${module.workspace.environment}"`
`"${var.cleaned_crawler_name}_${module.workspace.environment}"`

The module consists of the following parameters:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| cleaned_crawler_database | Glue database name | `string` | `cleaned` |
| cleaned_crawler_name | Glue crawler name | `string` | `cleaned` |
| cleaned_crawler_table_prefix | The table prefix used for catalog tables that are created | `string` | `""` |
| cleaned_crawler_targets |  Buckets target paths | `any` | `cleaned/` |
| curated_crawler_database | Glue database name | `string` | `curated` |
| curated_crawler_name | Glue crawler name | `string` | `curated` |
| curated_crawler_table_prefix | The table prefix used for catalog tables that are created | `string` | `""` |
| curated_crawler_targets | Buckets target paths | `any` | `curated/` |


### Amazon DynamoDB
This module is responsible for creating the dynamoDB.

#### Observation:

The name is composed as follows:

`OrganizationName-TableName`

This organization is populated by the workspace module.
#### Terraform example:

`"${module.workspace.organization}-${var.dynamodb_table_name}"`

The module consists of the following parameters:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| dynamodb_table_name | Name of the table | `string` | `""` |
| dynamodb_table_billing_mode | Controls the method of charging for read and write throughput. | `string` | `""` |
| dynamodb_table_hash_key | Hash Key | `string` | `true` |
| dynamodb_table_range_key |  Range Key | `string` | `true` |
| dynamodb_table_hash_key_attribute_type | Hash Key Attribute Type | `string` | `S` |
| dynamodb_table_range_key_attribute_type | Range Key Attribute Type | `string` | `S` |