variable "region" {
    description = "aws_region"
    default = "us-east-1"
}

variable "prefix" {
    default = "datalake-template"
}

variable "athena_output"{
    default = "aws-athena-query-results"
}

variable "bucket_support" {
    default = "datalake-template-support-us-east-1-435225306711-dev"
    
  
}

variable "athena_table" {
    descripition = "Table for connection in quicksight"
    default = ""
  
}
variable "group_prefix" {
    type = list(string)
    default = [
        "quicksight-adm-group",
        "quicksight-author-group"
    ]
  
}

variable "member_name" {
    description = "e-mail do usuário/colaborador para acesso ao quicksight"
    type = list(map(string))
    default = [{
            e-mail = "AWSReservedSSO_AWSAdministratorAccess_53df01f2b3062e4d/guilherme.santos@e-core.com"
            group = "quicksight-author-group"
        }
      ]
    
}

variable "athena_workgroup_name" {
  type  = string
  default = "athena-workgroup"
}

variable "table_schema_dataset"{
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