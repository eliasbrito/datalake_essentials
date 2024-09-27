## Amazon DynamoDB
This module is responsible for creating the dynamoDB.

#### Observation:

The name is composed as follows:

`OrganizationName-TableName-Environment`

This organization is populated by the workspace module.
#### Terraform example:

`"${module.workspace.organization}-${var.dynamodb_table_name}-${module.workspace.environment}"`

The module consists of the following parameters:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| dynamodb_table_name | Name of the table | `string` | `dynamodb_table` |
| dynamodb_table_billing_mode | Controls the method of charging for read and write throughput. | `string` | `PAY_PER_REQUEST` |
| dynamodb_table_hash_key | Hash Key | `string` | `hash_key` |
| dynamodb_table_range_key |  Range Key | `string` | `table_name` |
| dynamodb_table_hash_key_attribute_type | Hash Key Attribute Type | `string` | `S` |
| dynamodb_table_range_key_attribute_type | Range Key Attribute Type | `string` | `S` |