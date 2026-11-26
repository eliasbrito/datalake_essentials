import boto3
import sys
from awsglue.utils import getResolvedOptions

from data_eng_utils import logger

args = getResolvedOptions(sys.argv, ['destination_bucket_name', 'source_bucket_name'])

file = "teste.txt"
bucket_origin = args['source_bucket_name']

s3 = boto3.resource('s3')
bucket_dest = s3.Bucket(args['destination_bucket_name'])

def copy_from_temp(file,bucket,bucket_dest):
    source= { 'Bucket' : bucket,'Key':file}
    dest = f'{file}'
    logger.info(f"Copiando '{file}' de '{bucket}' para '{bucket_dest.name}'")
    bucket_dest.copy(source,dest)

copy_from_temp(file, bucket_origin, bucket_dest)