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

variable "group_prefix" {
    type = list(string)
    default = [
        "quicksight-adm",
        "quicksight-author"
    ]
  
}

variable "member_name" {
    description = "e-mail do usuário/colaborador para acesso ao quicksight"
    type = object({})
    default = {
      e-mail = "guilherme.santos@e-core.com"
      group = "quicksight-author"
    }
    sensitive = true
}

variable "athena_workgroup_name" {
  type  = string
  default = "athena-workgroup"
}


