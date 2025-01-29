#!/bin/bash
ENVIRONMENT=$1
PROJECT=$2
IMG_NAME=$3
REPOSITORY_URL=$4
REGION=$5
UUID_HASH=$6
IMAGE_TAG='latest'

ACCOUNT_ID=$(aws sts get-caller-identity | jq -r '.Account')

ARCHITECTURE=$(uname -m)

PLATFORM_OPTION=""
if [ "$ARCHITECTURE" == "arm64" ]; then
    PLATFORM_OPTION="--platform linux/amd64"
elif [ "$ARCHITECTURE" == "x86_64" ]; then
    PLATFORM_OPTION=""
else
    echo "Arquitetura não suportada: $ARCHITECTURE"
    exit 1
fi

aws ecr get-login-password --region ${REGION} | docker login --username AWS --password-stdin ${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com

docker -l debug buildx build --provenance false --pull -t ${REPOSITORY_URL}:${IMAGE_TAG} ${PLATFORM_OPTION} -f docker/Dockerfile.creation .
docker tag ${REPOSITORY_URL}:${IMAGE_TAG} ${REPOSITORY_URL}:${UUID_HASH}
docker push ${REPOSITORY_URL}:${IMAGE_TAG}
docker push ${REPOSITORY_URL}:${UUID_HASH}