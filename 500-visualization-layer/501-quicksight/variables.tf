#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
    description = "AWS Region"
    type        = string
    default     = "us-east-1"
}

variable "project_name" {
    description = "Organization prefix / Project Name"
    type        = string
    default     = "DataLake Essentials"
}

variable "athena_output"{
    description = "Folder to save results of athena"
    default = "aws-athena-query-results"
}

variable "athena_table" {
    description = "Table for connection in quicksight"
    type = list(string)
    default = [
        "query_1",
        "query_2",
        "query_3",
        "query_4",
        "query_5",
        "query_6",
        "query_7",
        "query_8"
        ]
  
}
variable "group_prefix" {
    description = "Groups for quicksight"
    type = list(string)
    default = [
        "quicksight-slv-author-group"
    ]
  
}

variable "member_name" {
    description = "username user/collaborator for quicksight access and group to which it should be added"
    type = list(map(string))
    default = [
        {
            username = "AWSReservedSSO_AWSAdministratorAccess_53df01f2b3062e4d/guilherme.santos@e-core.com"           
            group = "quicksight-slv-author-group"           
           
        }        
      ]
    
}

variable "athena_workgroup_name" {
  description = "The athena workgroup"
  type  = string
  default = "datalake-essentials"
}

variable "table_schema_dataset"{
    description = "The table schema in athena, necessary to be able to create the dataset in quicksight"
    type = list(list(map(string)))
    default = [
        [{
              name= "company",
              type= "STRING"
          },
          {
              name= "data",
              type= "DATETIME"
          },
          {
              name= "maior_dividendo",
              type= "DECIMAL"
          },
          {
              name= "menor_dividendo",
              type= "DECIMAL"
          }],
        [{
              name= "data",
              type= "DATETIME"

          },
          {
             name= "valor_fechamento",
             type= "DECIMAL"

          },
          {
            name= "company",
            type= "STRING"

          }],
        [{
            name= "volume",
            type= "INTEGER"
          },
          {
            name= "company",
            type= "STRING"
          },
          {
            name= "data",
            type= "DATETIME"
          }],
        [{
            name= "company",
            type= "STRING"
          },
          {
            name= "max_open",
            type= "DECIMAL"
          },
          {
            name= "min_open",
            type= "DECIMAL"
          },
          {
            name= "max_high",
            type= "DECIMAL"
          },
          {
            name= "min_high",
            type= "DECIMAL"
          },
          {
            name= "max_low",
            type= "DECIMAL"
          },
          {
            name= "min_low",
            type= "DECIMAL"
          },
          {
            name= "max_close",
            type= "DECIMAL"
          },
          {
            name= "min_close",
            type= "DECIMAL"
          },
          {
            name= "data",
            type= "DATETIME"
          }],
        [{
            name= "dividend_amount",
            type= "DECIMAL"

          },
          {
            name= "company",
            type= "STRING"
          },
          {
            name= "data",
            type= "DATETIME"
          }],
        [{
            name= "company",
            type= "STRING"
          },
          {
            name= "high",
            type= "DECIMAL"
          },
          {
            name= "low",
            type= "DECIMAL"
          },
          {
            name= "close",
            type= "DECIMAL"
          },
          {
            name= "data",
            type= "DATETIME"
          }],
        [{
            name= "data",
            type= "DATETIME"
          },
          {
            name= "company",
            type= "STRING"
          },
          {
            name= "close",
            type= "DECIMAL"
          }],
        [{
            name= "company",
            type= "STRING"
        },
        {
            name= "valueopen",
            type= "DECIMAL"
        },
        {
            name= "valueclose",
            type= "DECIMAL"
        },
        {
            name= "valuehigh",
            type= "DECIMAL"
        },
        {
            name= "valuelow",
            type= "DECIMAL"
        },
        {
            name= "dividendamount",
            type= "DECIMAL"
        },
        {
            name= "volume",
            type= "INTEGER"
        }]  
          
          
          ]  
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