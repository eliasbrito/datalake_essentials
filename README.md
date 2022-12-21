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

The module consists of the following parameters:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| logging_bucket_prefix | Logging bucket name | `string` | `sal` |
| support_bucket_prefix | Support bucket name | `string` | `support` |
| raw_bucket_prefix | Raw bucket name | `raw` | `true` |
| cleaned_bucket_prefix | Cleaned bucket name | `string` | `cleaned` |
| curated_bucket_prefix | Curated bucket name | `string` | `curated` |


### AWS Glue Crawler
This module is responsible for creating the crawlers, the resources created are:

* Cleaned crawler
* Cleaned database
* Curated crawler
* Curated database
* Parameter store

The module consists of the following parameters:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| cleaned_crawler_database | Glue database name | `string` | `cleaned` |
| cleaned_crawler_name | Glue crawler name | `string` | `cleaned` |
| cleaned_crawler_table_prefix | Table prefix | `string` | `""` |
| cleaned_crawler_targets |  Buckets target paths | `any` | `cleaned/` |
| curated_crawler_database | Glue database name | `string` | `curated` |
| curated_crawler_name | Glue crawler name | `string` | `curated` |
| curated_crawler_table_prefix | Table prefix | `string` | `""` |
| curated_crawler_targets | Buckets target paths | `any` | `curated/` |


### Amazon DynamoDB
This module is responsible for creating the dynamoDB.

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
