variable "region" {
    description = "aws_region"
    default = "us-east-1"
}

variable "prefix" {
    description = "Organization prefix"
    default = "datalake-foundation"
}

variable "athena_output"{
    description = "Folder to save results of athena"
    default = ""
}

variable "athena_table" {
    description = "Table for connection in quicksight"
    default = ""
  
}
variable "group_prefix" {
    description = "Groups for quicksight"
    type = list(string)
    default = [
        "quicksight-adm-group",
        "quicksight-author-group"
    ]
  
}

variable "member_name" {
    description = "username user/collaborator for quicksight access and group to which it should be added"
    type = list(map(string))
    default = [{
            username = "<sso-access>/<email-do-colaborador>"
            group = "group_prefix"
        }
      ]
    
}

variable "athena_workgroup_name" {
  description = "The athena workgroup"
  type  = string
  default = ""
}

variable "table_schema_dataset"{
    description = "The table schema in athena, necessary to be able to create the dataset in quicksight"
    type = list(map(string))
    default = [{
              name= "example1",
              type= "INTEGER"
          },
          {
              name= "example2",
              type= "STRING"
          },
          {
              name= "example3",
              type= "DECIMAL"
          }]  
}
variable "permissions_datasource" {
  description = "Permissions that users or groups can execute in datasource"  
  type = list(string)
  default = []
  
}

variable "permissions_dataset" {
  description = "Permissions that users or groups can execute in dataset"   
  type = list(string)
  default = []
  
}