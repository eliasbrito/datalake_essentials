# **Glue Job Cleaned to Curated**

This template create a Glue job.

1. This module creates the Glue Job of theCleaned to Curated.


## **Usage**

### **How to use the module**

1. To execute this module, simply make the source call to the module.

- `source` The path where the module is located must be inserted.

    ```
    source= "../../modules/glue_cleaned_to_curated"
    ``` 

2. For Job creation we assume some default values that can be changed in the variables.tf file, otherwise the default values in the input table will be assumed.

3. The bucket script codes are located in the `300-processing-layer/301-glue-job/src` folders, one for each respective job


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
  
## **Inputs**

These inputs must be filled according to the usage case.


| Name | Description | Type | Default |
|------|-------------|------|---------|
| name | Name of Job | `string` | `raw-to-cleaned` |
| script\_location | Destination of script in project | `string` | `s3://name_of_bucket_/job_cleaned_to_curated/script_job_raw_to_cleaned.py` |
| arguments | Arguments of job | `string` | `{}` |
| language | Language of script | `string` | `python` |
| role_arn | Role arn | `string` | `Create a role include policy allowing only access to buckets` |
| bookmark | Bookmark of script | `string` | `disabled` |


