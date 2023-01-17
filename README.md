# Data Lake Template #

Text here
# Data Lake Foundation #

## **1 - Purpose**

This project has a set of modules for creating the infrastructure of a DataLake. Among these modules we have the following resources:

* Storage Layer
* Processing Layer
* Ocherstration Layer
* Visualization Layer
* Security Layer 

The modules are capable of loading multiple resources into DataLake, removing the complexity of uploading individual resources, and only need to pass a few parameters to create the resources. 

## 2 - Reference Architecture
![alt text](arquitetura_datalake.png)

## 3 - How to use
To execute the following modules we just need to make a reference and change the parameters of the variables. As we can see in the example below:

1. To execute this module, simply make the source call to the module.

- `source` The path where the module is located must be inserted.

    ```
    source= "../../modules/glue_cleaned_to_curated"
    ``` 

-  The project makes use of the `workspace` module that are variables used in all modules, in it must be changed the variables.

    ```
    workspace_name - Name of workspace (dev, stage, prod)
    ``` 


    ```
    organization - Name of client (solvimm)
    ``` 
	
2. The module can be called up within a `main.tf` in this project we have layers that have a main.tf for creating each module. But it is possible to create a new `main.tf` and just reference each module.

3. The bucket script codes are located in the folders `layer`, one for each respective resource


- Exemple to execute `main.tf` locate in 300-processing-layer
  ```
  module "glue_cleaned_to_curated" {
	source          = "../../modules/glue_cleaned_to_curated"
	name            = "${var.name_cleaned_to_curated}"
	script_location = "${var.script_location_cleaned_to_curated}"
	arguments       = "${var.arguments_cleaned_to_curated}"
	language        = "${var.language_cleaned_to_curated}"
	bookmark        = "${var.bookmark_cleaned_to_curated}"
	role_arn        = "${var.role_arn_cleaned_to_curated}"
  }
  ```

	You can build a new main.tf and select only the modules you need.

4. To use the modules there is a logical order of dependencies, this order exists because the next layer may need a resource created in the previous layer. 
The order of execution of the modules should be as follows
	- 200 - Storage
	- 300 - Processing
	- 400 - Orchestration
	- 500 - Visualization
	- 600 - Security


5. For each module there is a `readme` with the details of the variables and which parameters are needed to create the module and how to use them.
The modules need variables to be created, so we have this detail in the `readme` of each module. There we find the parameters that are used as default and which are mandatory for the use of the module.
	- [Storage - S3](modules/s3Buckets/README.md)
	- [Storage - DMS ](modules/dms/README.md)
	- [Storage - Crawler](modules/glue-crawler/README.md)
	- [Storage - DynamoDB](modules/dynamoDB/README.md)
	- [Processing](modules/glue_raw_to_cleaned/README.md)
	- [Orchestration](modules/stepfunction/README.md)
	- [Visualization](modules/quicksight/README.md)
	- [Security - LakeFormation](modules/lakeformation/README.md)
	- [Security - Secrets Manager](modules/secrets-manager/README.md)
	

## 4 - Important Notes
#### Unexpected changes during plan and apply
Unexpected changes during plan and implementation
When configuring modules for "create before destroy" behavior, any change to a rule will cause a new group to be created with all the new rules. This can make a small change seem like a big one, but it is intentional and should not cause concern.



## 5 - Requirements

This project was developed in Terraform, so we have a few steps to start with:
	
	$ terraform init
    $ terraform workspace new (name of workspace)
    $ terraform plan
	$ terraform apply
	

[More details Terraform](https://developer.hashicorp.com/terraform/intro)

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0.0 |

More details for instalation of Terraform:
[Install Terraform](https://developer.hashicorp.com/terraform/downloads)

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0.0 |
