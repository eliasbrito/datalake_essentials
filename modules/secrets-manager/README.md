# **Datalake-Template Secrets Manager Module**

This template creates a generic Secrets on Secrets Manager.

## **Usage**

### **How to use this Secrets Manager Module**

1. Go to the Secrets Manager layer path (`\datalake-tamplate\600-security-layer\601-secrets-manager`) in your terminal.

2. Use `terraform init` in the terminal.

3. Use `terraform worspace list` to check the workspace you are working in.

4. Use `terraform workspace select <workspace_name>` to select the workspace that you want. If it doesn't exist, use `terraform workspace new <workspace_name>` and select the workspace you created using the `terraform workspace select` command.

5. Use `terraform workspace plan` and check if everything is ok.

6. If is OK, do `terraform apply` to deploy the module.

## **Inputs**

These inputs must be filled according to the usage case.

| Name | Description | Type | Default |
|------|-------------|------|---------|
| secrets\_name | The Secrets name | `string` | `dev/source/database` |
