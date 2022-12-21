# **Glue Job Raw to Cleaned**

This template create a Glue job.

1. This module creates the Glue Job of the Raw to Cleaned.


## **Usage**

### **How to use the module**

1. To execute this module, simply make the source call to the module.

- `source` The path where the module is located must be inserted.

    ```
    source= "../../modules/glue_raw_to_cleaned"
    ```

2. For Job creation we assume some default values that can be changed in the variables.tf file, otherwise the default values in the input table will be assumed.

3. The bucket script codes are located in the `300-processing-layer/301-glue-job/src` folders, one for each respective job


- Exemple to execute `main.tf` locate in 300-processing-layer
  ```
  module "glue_raw_to_cleaned" {
    source          = "../../modules/glue_raw_to_cleaned"
    name            = "${var.name_raw_to_cleaned}"
    script_location = "${var.script_location_raw_to_cleaned}"
    arguments       = "${var.arguments_raw_to_cleaned}"
    language        = "${var.language_raw_to_cleaned}"
    bookmark        = "${var.bookmark_raw_to_cleaned}"
    role_arn        = "${var.role_arn_raw_to_cleaned}"
  }
  ```
## **Inputs**

These inputs must be filled according to the usage case.


| Name | Description | Type | Default |
|------|-------------|------|---------|
| name | Name of Job | `string` | `raw-to-cleaned` |
| script\_location | Destination of script in project | `string` | `s3://name_of_bucket_/job_raw_to_cleaned/script_job_raw_to_cleaned.py` |
| arguments | Arguments of job | `string` | `{}` |
| language | Language of script | `string` | `python` |
| role_arn | Role arn | `string` | `Create a role include policy allowing only access to buckets` |
| bookmark | Bookmark of script | `string` | `disabled` |


