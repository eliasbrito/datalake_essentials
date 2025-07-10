#!/bin/bash
ENVIRONMENT=$1
PROJECT=$2
IMGNAME=$3
REPOSITORY_URL=$4
REGION=$5
DOCKER_FILE=$6

ACCOUNT_ID=$(aws sts get-caller-identity | jq -r '.Account')

aws ecr get-login-password --region ${REGION} | docker login --username AWS --password-stdin ${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com

docker build -t ${PROJECT}-${IMGNAME}-${ENVIRONMENT} ${PLATFORM_OPTION} -f ${DOCKER_FILE} .
docker tag ${PROJECT}-${IMGNAME}-${ENVIRONMENT}:latest ${REPOSITORY_URL}:latest
docker push ${REPOSITORY_URL}:latest