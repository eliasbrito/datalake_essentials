# BIBLIOTECAS DE TERCEIROS
import awswrangler as wr
import boto3
from botocore.exceptions import ClientError
import boto3

def get_secret(secret_name, region_name):
    """
    Retrieves the secret string from AWS Secrets Manager.

    Args:
        secret_name (str): The name or ARN of the secret in AWS Secrets Manager.
        region_name (str): The AWS region where the secret is stored.

    Raises:
        Exception: If there's an error retrieving the secret from AWS Secrets Manager, this exception is raised with details.

    Returns:
        str: The secret string retrieved from AWS Secrets Manager.
    """
    session = boto3.session.Session()
    client = session.client(service_name="secretsmanager", region_name=region_name)

    try:
        get_secret_value_response = client.get_secret_value(SecretId=secret_name)
    except ClientError as e:
        print(f"Error collecting API secret in Secrets Manager {secret_name}: {str(e)}")
        raise ClientError(
            f"Error collecting API secret in Secrets Manager {secret_name}: {str(e)}"
        )

    return get_secret_value_response["SecretString"]


def get_parameter(parameter_name, client, with_decryption=True):
    """
    Retrieves the parameter value from AWS Systems Manager Parameter Store.

    Args:
        parameter_name (str): The name or path of the parameter in AWS Systems Manager Parameter Store.
        client (boto3.client): The initialized boto3 client for AWS Systems Manager.
        with_decryption (bool, optional): Whether to decrypt the parameter value if it's encrypted. Defaults to True.

    Returns:
        str: The parameter value retrieved from AWS Systems Manager Parameter Store.

    Raises:
        Exception: If there's an error retrieving the parameter from AWS Systems Manager Parameter Store, this exception is raised with details.
    """
    try:
        get_parameter_response = client.get_parameter(
            Name=parameter_name, WithDecryption=with_decryption
        )
    except ClientError as e:
        print(f"Error collecting parameter in Parameter Store {parameter_name}: {str(e)}")
        raise ClientError(
            f"Error collecting parameter in Parameter Store {parameter_name}: {str(e)}"
        )

    return get_parameter_response["Parameter"]["Value"]


def put_parameter(
    parameter_name, parameter_value, client, type_parameter, overwrite=True
):
    """
    Updates or creates a parameter in AWS Systems Manager Parameter Store.

    Args:
        parameter_name (str): The name or path of the parameter to update/create in AWS Systems Manager Parameter Store.
        parameter_value (str): The value to set for the parameter.
        client (boto3.client): The initialized boto3 client for AWS Systems Manager.
        type_parameter (str): The type of the parameter ('String', 'StringList', or 'SecureString').
        overwrite (bool, optional): Whether to overwrite an existing parameter with the same name. Defaults to True.

    Raises:
        Exception: If there's an error updating/creating the parameter in AWS Systems Manager Parameter Store, this exception is raised with details.
    """
    try:
        client.put_parameter(
            Name=parameter_name,
            Value=parameter_value,
            Overwrite=overwrite,
            Type=type_parameter,
        )
    except ClientError as e:
        print(f"Error updating parameter in Parameter Store {parameter_name}: {str(e)}")
        raise ClientError(
            f"Error updating parameter in Parameter Store {parameter_name}: {str(e)}"
        )


def save_to_parquet_on_s3(df, path, source, table, date_of_process = 'does not have', mode="overwrite"):
    """
    Saves a DataFrame to a Parquet file on an S3 bucket.

    Args:
        df (pandas.DataFrame): The DataFrame to save.
        bucket (str): The name of the S3 bucket.
        key (str): The path to the file on the S3 bucket.
    """

    try:
        if df.empty:

            print(f"No data extracted from {source} {table} with date {date_of_process}")
            return "null"
        else:
            response = wr.s3.to_parquet(
                df=df, path=path, index=False, dataset=True, mode=mode
            )
            return response["paths"]
    except ClientError as e:
        print(f"Error in saving data to S3 {path}: {str(e)}")
        raise ClientError(
            f"Error in saving data to S3 {path}: {str(e)}"
        )

