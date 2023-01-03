# **Datalake-Template Lakeformation Module**

This template creates the following resources on Lakeformation:

1. Create an IAM Role for the s3 buckets that will be registered in Datalake locations.

2. Create and attach a IAM Policy for the Role created before.

3. Register the support, raw, cleaned and curated bucket in Datalake locations.

4. Allow the crawlers to access their respectives s3 buckets and Databases and/or tables.

6. Allows the glue jobs to access their respectives s3 buckets.

7. Allows Quicksight to access their respectives s3 buckets and Databases and/or tables.

## **Usage**

### **How to use this Lakeformation Module**

1. Go to the Lakeformation layer path (`\datalake-tamplate\600-security-layer\602-lakeformation`) in your terminal.

2. Use `terraform init` in the terminal.

3. Use `terraform worspace list` to check the workspace you are working in.

4. Use `terraform workspace select <workspace_name>` to select the workspace that you want. If it doesn't exist, use `terraform workspace new <workspace_name>` and select the workspace you created using the `terraform workspace select` command.

5. Use `terraform workspace plan` and check if everything is ok.

6. If is OK, do `terraform apply` to deploy the module.
