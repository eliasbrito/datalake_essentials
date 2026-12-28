 **Quicksight**

This template create a quicksight.

1. This module creates the quicksight.


## **Usage**

### **How to use the module**

1. To execute this module, simply make the source call to the module.

- `source` The path where the module is located must be inserted.

    ```
    source= "../../modules/quicksight" 
    ``` 

2. For the creation of resources there are some values that must be passed in the variables.tf file, the variables are described in the input table.


- Exemple to execute `main.tf` locate in 500-visualization-layer
 <pre>
  module "quicksight" {
  source                   = "../../modules/quicksight"  
  account_id               = "${data.aws_caller_identity.current.account_id}"
  athena_output            = "${var.athena_output}"  
  athena_workgroup_name    = "${var.athena_workgroup_name}" 
  group_prefix             = "${var.group_prefix}" 
  member_name              = "${var.member_name}" 
  table_schema_dataset     = "${var.table_schema_dataset}"
  athena_table             = "${var.athena_table}"
  permissions_datasource   = "${var.permissions_datasource}"
  permissions_dataset      = "${var.permissions_dataset}"
  }</pre>
  

## **Inputs**

These inputs must be filled according to the usage case.


| Name | Description | Modality| Type | Default |
|------|-------------|---------|------|---------|
| account_id | Current account id |`Default System`| `string` | <pre>`{}`</pre> |
| athena_output|Folder to save results of athena| `Optional` | `string` | <pre>`aws-athena-query-results`</pre> |
| athena_workgroup_name | The athena workgroup for quicksight connect |`Optional`| `string` | <pre>`athena-workgroup`</pre> |
| group_prefix | Groups for quicksight| `Mandatory` |`list(string)`| <pre>`["quicksight-adm-group","quicksight-author-group"]`</pre> |
| member_name  | username user/collaborator for quicksight access and group to which it should be added | `Mandatory` |`list(map(string))` |<pre>`[{`<br/> `username = "<sso-access>/<email-do-colaborador>"` `group = "group_prefix"`<br/>`}]`</pre>
| table_schema_dataset | The table schema in athena, necessary to be able to create the dataset in quicksight|`Mandatory`| `list(list(map(string)))` |  <pre>`[`<br/> `{name= "example1",type= "INTEGER"},`<br/> `{name= "example2",type= "STRING"},`<br/> `{name= "example3",type=DECIMAL"}`<br/>`]`</pre>|
| athena_table | Table for connection in quicksight | `Mandatory` |`string` | <pre>`curated`</pre> |
| permissions_datasete | Permissions that users or groups can execute in datasete |`Optional`|`list(string)`|<pre>`[`<br/>`"quicksight:PassDataSet",`<br/>`"quicksight:DescribeIngestion",`<br/>`"quicksight:CreateIngestion",`<br/>`"quicksight:UpdateDataSet",`<br/>`"quicksight:DeleteDataSet",`<br/>`"quicksight:DescribeDataSet",`<br/>`"quicksight:CancelIngestion",`<br/>`"quicksight:DescribeDataSetPermissions",`<br/>`"quicksight:ListIngestions",`<br/>`"quicksight:UpdateDataSetPermissions"`<br/>`]`</pre>|
|permissions_datasource | Permissions that users or groups can execute in datasource |`Optional`|`list(string)`|<pre>`[`<br/>`"quicksight:DeleteDataSource",`<br/>`"quicksight:DescribeDataSource",`<br/>`"quicksight:DescribeDataSourcePermissions",`<br/>`"quicksight:PassDataSource",`<br/>`"quicksight:UpdateDataSource",`<br/>`"quicksight:UpdateDataSourcePermissions",`<br/>`]`</pre>