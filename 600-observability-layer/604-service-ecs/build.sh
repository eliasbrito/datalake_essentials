#!/bin/bash
REGION=$1
REPOSITORY_URL=$2

ACCOUNT_ID=$(aws sts get-caller-identity --output json | jq -r '.Account')

ARCHITECTURE=$(uname -m)

if [ "$ARCHITECTURE" == "x86_64" ]; then
    PLATFORM_OPTION=""
elif [ "$ARCHITECTURE" == "arm64" ]; then
    PLATFORM_OPTION="--platform linux/amd64"
else
    echo "Arquitetura não suportada: $ARCHITECTURE"
    exit 1
fi

aws ecr get-login-password --region ${REGION} | docker login --username AWS --password-stdin ${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com

docker pull ${PLATFORM_OPTION} openmetadata/ingestion:1.5.10
docker tag openmetadata/ingestion:1.5.10 ${REPOSITORY_URL}:ingestion
docker push ${REPOSITORY_URL}:ingestion

docker pull ${PLATFORM_OPTION} elasticsearch:8.10.2
docker tag elasticsearch:8.10.2 ${REPOSITORY_URL}:elasticsearch
docker push ${REPOSITORY_URL}:elasticsearch

docker pull ${PLATFORM_OPTION} openmetadata/server:1.5.10
docker tag openmetadata/server:1.5.10 ${REPOSITORY_URL}:server
docker push ${REPOSITORY_URL}:server

docker pull ${PLATFORM_OPTION} openmetadata/db:1.5.10
docker tag openmetadata/db:1.5.10 ${REPOSITORY_URL}:db
docker push ${REPOSITORY_URL}:db