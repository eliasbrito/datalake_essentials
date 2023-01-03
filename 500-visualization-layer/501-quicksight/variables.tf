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
    default = "aws-athena-query-results"
}

variable "athena_table" {
    description = "Table for connection in quicksight"
    default = "curated"
  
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
            username = "AWSReservedSSO_AWSAdministratorAccess_53df01f2b3062e4d/guilherme.santos@e-core.com"
            group = "quicksight-author-group"
        }
      ]
    
}

variable "athena_workgroup_name" {
  description = "The athena workgroup"
  type  = string
  default = "athena-workgroup"
}

variable "table_schema_dataset"{
    description = "The table schema in athena, necessary to be able to create the dataset in quicksight"
    type = list(map(string))
    default = [{
              name= "row id",
              type= "INTEGER"
          },
          {
              name= "order id",
              type= "STRING"
          },
          {
              name= "order date",
              type= "STRING"
          },
          {
              name= "date key",
              type= "INTEGER"
          },
          {
              name= "contact name",
              type= "STRING"
          },
          {
              name= "country",
              type= "STRING"
          },
          {
              name= "city",
              type= "STRING"
          },
          {
              name= "region",
              type= "STRING"
          },
          {
              name= "subregion",
              type= "STRING"
          },
          {
              name= "customer",
              type= "STRING"
          },
          {
              name= "customer id",
              type= "INTEGER"
          },
          {
              name= "industry",
              type= "STRING"
          },
          {
              name= "segment",
              type= "STRING"
          },
          {
              name= "product",
              type= "STRING"
          },
          {
              name= "license",
              type= "STRING"
          },
          {
              name= "sales",
              type= "DECIMAL"
          },
          {
              name= "quantity",
              type= "INTEGER"
          },
          {
              name= "discount",
              type= "DECIMAL"
          },
          {
              name= "profit",
              type= "DECIMAL"
          }]  
}