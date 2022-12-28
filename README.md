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
![alt text](arquitetura.png)

## 3 - How to use
To execute the following modules we just need to make a reference and change the parameters of the variables. As we can see in the example below:

1. To execute this module, simply make the source call to the module.

- `source` The path where the module is located must be inserted.

    ```
    source= "../../modules/glue_cleaned_to_curated"
    ``` 

2. For each module there is a readme with the details of the variables and which parameters are needed to create the module and how to use them



## 4 - Important Notes
#### Unexpected changes during plan and apply
Unexpected changes during plan and implementation
When configuring modules for "create before destroy" behavior, any change to a rule will cause a new group to be created with all the new rules. This can make a small change seem like a big one, but it is intentional and should not cause concern.

## 5 - Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0.0 |
