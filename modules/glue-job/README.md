# **Glue Job**

This template create a Glue job.

1. This module creates the Glue Job.


## **Usage**

### **How to use the module**

1. To execute this module, simply make the source call to the module.

- `source` The path where the module is located must be inserted.

    ```
    source= "../../modules/glue_job"
    ``` 

2. For Job creation we assume some default values that can be changed in the variables.tf file, otherwise the default values in the input table will be assumed.

3. The bucket script codes are located in the `300-processing-layer/301-glue-job/src` folders, one for each respective job


- Exemple to execute `main.tf` locate in 300-processing-layer
  ```
  module "glue_raw_to_cleaned" {
    source                  = "../../modules/glue-job"

    job_name                = "${var.name_raw_to_cleaned}"
    role_glue_job_arn       = "${aws_iam_role.role_raw_to_cleaned.arn}"
    number_of_workers       = "${var.number_of_workers_raw_to_cleaned}"
    script_location_s3      = "${var.script_location_s3_raw_to_cleaned}"
    script_file_name        = "${var.script_file_name_raw_to_cleaned}"
    arguments               = "${var.arguments_raw_to_cleaned}"
    support_bucket_name     = "${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}"
    source_bucket_name      = "${data.aws_ssm_parameter.ssm_param_raw_bucket_name.value}"
    destination_bucket_name = "${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}"
    glue_version            = "${var.glue_version_raw_to_cleaned}"
    worker_type             = "${var.worker_type_raw_to_cleaned}"
    description             = "${var.description_raw_to_cleaned}"
    max_retries             = "${var.max_retries_raw_to_cleaned}"
    timeout                 = "${var.timeout_raw_to_cleaned}"
    max_concurrent          = "${var.max_concurrent_raw_to_cleaned}"
  }

  module "glue_cleaned_to_curated" {
    source                  = "../../modules/glue-job"

    job_name                = "${var.name_cleaned_to_curated}"
    role_glue_job_arn       = "${aws_iam_role.role_cleaned_to_curated.arn}"
    number_of_workers       = "${var.number_of_workers_cleaned_to_curated}"
    script_location_s3      = "${var.script_location_s3_cleaned_to_curated}"
    script_file_name        = "${var.script_file_name_cleaned_to_curated}"
    arguments               = "${var.arguments_cleaned_to_curated}"
    support_bucket_name     = "${data.aws_ssm_parameter.ssm_param_support_bucket_name.value}"
    source_bucket_name      = "${data.aws_ssm_parameter.ssm_param_cleaned_bucket_name.value}"
    destination_bucket_name = "${data.aws_ssm_parameter.ssm_param_curated_bucket_name.value}"
    glue_version            = "${var.glue_version_cleaned_to_curated}"
    worker_type             = "${var.worker_type_cleaned_to_curated}"
    description             = "${var.description_cleaned_to_curated}"
    max_retries             = "${var.max_retries_cleaned_to_curated}"
    timeout                 = "${var.timeout_cleaned_to_curated}"
    max_concurrent          = "${var.max_concurrent_cleaned_to_curated}"
  }
  ```
  
## **Inputs**

These inputs must be filled according to the usage case.


| Name | Description | Type | Default |
|------|-------------|------|---------|
| job_name | Name of Job | `string` | `"glue-job"` |
| glue_version | The version of Glue to use | `string` | `"4.0"` |
| worker_type | The type of predefined worker that is allocated when a job runs | `string` | `"G.1X"` |
| script_location_s3 | Destination of script in S3 | `string` | `""` |
| script_file_name | Script file name | `string` | `""` |
| number_of_workers | Number of works | `number` | `2` |
| description | Description about the Glue Job | `string` | `""` |
| max_retries | Number of retries | `number` | `0` |
| timeout | The job timeout in minutes | `number` | `2880` |
| max_concurrent | The maximum number of concurrent runs that are allowed for this job | `number` | `1` |
| arguments | Arguments of job | `map(string)` | `"python", "disabled", "false"` |
| extra_py_files | List of S3 URIs passed via `--extra-py-files` | `list(string)` | `[]` |
| additional_python_modules | List of pip packages passed via `--additional-python-modules` | `list(string)` | `[]` |
| extra_arguments | Additional Glue job arguments merged into `default_arguments` | `map(string)` | `{}` |

These variables receive values that are collected inside the layer and passed in the module call.


| Name | Description | Type | Default |
|------|-------------|------|---------|
| support_bucket_name | Support bucket name | `string` | `""` |
| source_bucket_name | Source bucket name | `string` | `""` |
| destination_bucket_name | Destination bucket name | `string` | `""` |
| role_glue_job_arn | Glue job role arn | `string` | `""` |