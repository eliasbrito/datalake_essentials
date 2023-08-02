import boto3
import json

file = "teste.txt"
bucket_origin = "datalake-template-cleaned-us-east-1-435225306711-dev"

s3 = boto3.resource('s3')
bucket_dest = s3.Bucket("datalake-template-curated-us-east-1-435225306711-dev")


def copy_from_temp(file,bucket,bucket_dest):
    source= { 'Bucket' : bucket,'Key':file}
    dest = f'{file}'
    bucket_dest.copy(source,dest)

copy_from_temp(file, bucket_origin, bucket_dest)