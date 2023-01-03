# Intro
Módule that creates a stepfunction wich contais two glue jobs and two glue crawlers, each one beeing a pair from cleaned and curated layers(raw_to_cleaned job and cleaned crawler, cleaned_to_curated job and curated crawler)

It gets the job's and crawler's parameters from parameter store in data.tf file

## **Parameters**
No parameters are needed, but there are some optional parameter such as:

| Name | Description | Type | Default |
|------|-------------|------|:---------:|
| definition | The stepfunction definition. It needs to be into jsondecode() | `json` | See main.tf file |
| name | The name of stepfunction | `string` | `datalake-stepfunctions-${module.workspace.environment}` |
| role_arn | Arn of IAM role that should be associated wich the stepfunction | `json` | See main.tf |
| type |  Type of stepfunction(STANDARD or EXPRESS) | `string` | `STANDARD` |

## **Obs:**
If you don't wanna use us-east-1 as your deploy region, change the default value of "aws_region" in variables.tf file

