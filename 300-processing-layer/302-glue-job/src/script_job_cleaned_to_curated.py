import sys
from awsglue.utils import getResolvedOptions
from pyspark.context import SparkContext
from awsglue.context import GlueContext
from awsglue.job import Job
import boto3

args = getResolvedOptions(sys.argv, ['destination_bucket_name', 'source_bucket_name', 'JOB_NAME'])
sc = SparkContext()
glueContext = GlueContext(sc)
spark = glueContext.spark_session
job = Job(glueContext)
job.init(args['JOB_NAME'], args)

file = "teste.txt"
bucket_origin = args['source_bucket_name']

s3 = boto3.resource('s3')
bucket_dest = s3.Bucket(args['destination_bucket_name'])

def copy_from_temp(file,bucket,bucket_dest):
    source= { 'Bucket' : bucket,'Key':file}
    dest = f'{file}'
    bucket_dest.copy(source,dest)

copy_from_temp(file, bucket_origin, bucket_dest)

job.commit()