# Data Lake Foundation #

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

#### Observations:
* The name of the replication instance is composed as follows:

`OrganizationName-ReplicationInstanceName-Environment`

The organization name and environment are populated in the workspace module.

#### Terraform example:
`"${module.workspace.organization}-${var.dms_replication_instance_name}-${module.workspace.environment}"`

* The source and target endpoint variables are the same. What differs from each other in the module call is the prefix at the beginning of the name.

#### Example:
* Endpoint Database Name
    * `source_dms_endpoint_database_name`
    * `target_dms_endpoint_database_name`

* Endpoint Type
    * `source_dms_endpoint_type`
    * `target_dms_endpoint_type`


The module consists of the following parameters:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| source_dms_endpoint_database_name  | Name of the endpoint database | `string` | `source-database` |
| source_dms_endpoint_name | Database endpoint indetifier | `string` | `source-dms-endpoint` |
| source_dms_endpoint_type | Type of endpoint | `string` | `source` |
| source_dms_endpoint_engine_name |  Type of engine for the endpoint | `bool` | `true` |
| source_dms_endpoint_extra_connection_attributes | Additional attributes associated with the connection | `string` | `""` |
| source_dms_endpoint_kms_key_arn (Required when engine_name is mongodb, optional otherwise) | ARN for the KMS key that will be used to encrypt the connection | `string` | `""` |
| source_dms_endpoint_password (Optional) | Password to be used to login to the endpoint database | `string` | `""` |
| source_dms_endpoint_port (Optional) | Port used by the endpoint database | `number` | `null` |
| source_dms_endpoint_server_name (Optional) | Host name of the server | `string` | `""` |
| source_dms_endpoint_ssl_mode (Optional / Default: none) | SSL mode to use for the connection | `string` | `""` |
| source_dms_endpoint_username (Optional) | User name to be used to login to the endpoint database | `string` | `""` |
| target_dms_endpoint_database_name | Name of the endpoint database | `string` | `target-database` |
| target_dms_endpoint_name | Database endpoint indetifier | `string` | `target-dms-endpoint` |
| target_dms_endpoint_type | Type of endpoint | `string` | `target` |
| target_dms_endpoint_engine_name | Type of engine for the endpoint | `string` | `aurora` |
| target_dms_endpoint_extra_connection_attributes | Additional attributes associated with the connection | `string` | `""` |
| target_dms_endpoint_kms_key_arn (Required when engine_name is mongodb, optional otherwise) | ARN for the KMS key that will be used to encrypt the connection | `string` | `""` |
| target_dms_endpoint_password (Optional) | Password to be used to login to the endpoint database | `string` | `""` |
| target_dms_endpoint_port (Optional) | Port used by the endpoint database | `number` | `null` |
| target_dms_endpoint_server_name (Optional) | Host name of the server | `string` | `""` |
| target_dms_endpoint_ssl_mode (Optional / Default: none) | SSL mode to use for the connection | `string` | `none` |
| target_dms_endpoint_username (Optional) | User name to be used to login to the endpoint database | `string` | `""` |
| dms_replication_subnet_group_description | Subnet Group description | `string` | `none` |
| dms_replication_subnet_group_name | The name for the replication subnet group | `string` | `dms-replication-subnet-group` |
| dms_replication_subnet_id_0 | EC2 subnet ID for the subnet group | `string` | `""` |
| dms_replication_subnet_id_1 | EC2 subnet ID for the subnet group | `string` | `""` |
| dms_replication_instance_allocated_storage (Optional / Default: 50) | The amount of storage to be initially allocated for the replication instance | `number` | `50` |
| dms_replication_instance_apply_immediately (Optional / Default: false) | Indicates whether the changes should be applied immediately or during the next maintenance window | `bool` | `false` |
| dms_replication_instance_auto_minor_version_upgrade (Optional / Default: false) | Indicates that minor engine upgrades will be applied automatically to the replication instance during the maintenance window | `bool` | `false` |
| dms_replication_instance_availability_zone (Optional) | The EC2 Availability Zone that the replication instance will be created in | `string` | `""` |
| dms_replication_instance_engine_version (Optional)| The engine version number of the replication instance | `string` | `""` |
| dms_replication_instance_kms_key_arn (Optional) | The name for the replication subnet group | `string` | `""` |
| dms_replication_instance_multi_az (Optional) | Specifies if the replication instance is a multi-az deployment | `bool` | `false` |
| dms_replication_instance_publicly_accessible (Optional / Default: false) | Specifies the accessibility options for the replication instance | `bool` | `false` |
| dms_replication_instance_class | Instance Class | `string` | `dms.t3.micro` |
| dms_replication_instance_name | The replication instance identifier | `string` | `dms-replication-instance` |
| dms_replication_instance_vpc_security_group_ids (Optional) | A list of VPC security group IDs to be used with the replication instance | `string` | `""` |
| dms_replication_task_migration_type | The migration type | `string` | `full-load` |
| dms_replication_task_name | The replication task identifier | `string` | `dms-replication-task` |
| dms_replication_task_settings  (Optional) | An escaped JSON string that contains the task settings | `string` | `""` |
| dms_replication_task_table_mappings | An escaped JSON string that contains the table mappings | `string` | `{\"rules\":[{\"rule-type\":\"selection\",\"rule-id\":\"1\",\"rule-name\":\"1\",\"object-locator\":{\"schema-name\":\"%\",\"table-name\":\"%\"},\"rule-action\":\"include\"}]}` |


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
