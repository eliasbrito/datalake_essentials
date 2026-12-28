# VPC Endpoints
output "vpc_endpoint_s3_id" {
  description = "O ID do VPC endpoint para S3"
  value       = concat(aws_vpc_endpoint.s3.*.id, [""])[0]
}

output "vpc_endpoint_s3_pl_id" {
  description = "A lista de prefixos para o VPC endpoint do S3."
  value       = concat(aws_vpc_endpoint.s3.*.prefix_list_id, [""])[0]
}

output "vpc_endpoint_s3_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do S3."
  value       = flatten(aws_vpc_endpoint.s3.*.network_interface_ids)
}

output "vpc_endpoint_s3_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do S3."
  value       = flatten(aws_vpc_endpoint.s3.*.dns_entry)
}

output "vpc_endpoint_dynamodb_id" {
  description = "O ID do VPC endpoint para dynamodb"
  value       = concat(aws_vpc_endpoint.dynamodb.*.id, [""])[0]
}

output "vpc_endpoint_dynamodb_pl_id" {
  description = "A lista de prefixos para o VPC endpoint do dynamodb."
  value       = concat(aws_vpc_endpoint.dynamodb.*.prefix_list_id, [""])[0]
}

output "vpc_endpoint_sqs_id" {
  description = "O ID do VPC endpoint para SQS"
  value       = concat(aws_vpc_endpoint.sqs.*.id, [""])[0]
}

output "vpc_endpoint_sqs_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do SQS."
  value       = flatten(aws_vpc_endpoint.sqs.*.network_interface_ids)
}

output "vpc_endpoint_sqs_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do SQS."
  value       = flatten(aws_vpc_endpoint.sqs.*.dns_entry)
}

output "vpc_endpoint_lambda_id" {
  description = "O ID do VPC endpoint para Lambda"
  value       = concat(aws_vpc_endpoint.lambda.*.id, [""])[0]
}

output "vpc_endpoint_lambda_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Lambda."
  value       = flatten(aws_vpc_endpoint.lambda.*.network_interface_ids)
}

output "vpc_endpoint_lambda_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Lambda."
  value       = flatten(aws_vpc_endpoint.lambda.*.dns_entry)
}

output "vpc_endpoint_codebuild_id" {
  description = "O ID do VPC endpoint para codebuild"
  value       = concat(aws_vpc_endpoint.codebuild.*.id, [""])[0]
}

output "vpc_endpoint_codebuild_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do codebuild."
  value       = flatten(aws_vpc_endpoint.codebuild.*.network_interface_ids)
}

output "vpc_endpoint_codebuild_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do codebuild."
  value       = flatten(aws_vpc_endpoint.codebuild.*.dns_entry)
}

output "vpc_endpoint_codecommit_id" {
  description = "O ID do VPC endpoint para codecommit"
  value       = concat(aws_vpc_endpoint.codecommit.*.id, [""])[0]
}

output "vpc_endpoint_codecommit_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do codecommit."
  value       = flatten(aws_vpc_endpoint.codecommit.*.network_interface_ids)
}

output "vpc_endpoint_codecommit_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do codecommit."
  value       = flatten(aws_vpc_endpoint.codecommit.*.dns_entry)
}

output "vpc_endpoint_git_codecommit_id" {
  description = "O ID do VPC endpoint para git_codecommit"
  value       = concat(aws_vpc_endpoint.git_codecommit.*.id, [""])[0]
}

output "vpc_endpoint_git_codecommit_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do git_codecommit."
  value       = flatten(aws_vpc_endpoint.git_codecommit.*.network_interface_ids)
}

output "vpc_endpoint_git_codecommit_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do git_codecommit."
  value       = flatten(aws_vpc_endpoint.git_codecommit.*.dns_entry)
}

output "vpc_endpoint_config_id" {
  description = "O ID do VPC endpoint para config"
  value       = concat(aws_vpc_endpoint.config.*.id, [""])[0]
}

output "vpc_endpoint_config_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do config."
  value       = flatten(aws_vpc_endpoint.config.*.network_interface_ids)
}

output "vpc_endpoint_config_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do config."
  value       = flatten(aws_vpc_endpoint.config.*.dns_entry)
}

output "vpc_endpoint_secretsmanager_id" {
  description = "O ID do VPC endpoint para secretsmanager"
  value       = concat(aws_vpc_endpoint.secretsmanager.*.id, [""])[0]
}

output "vpc_endpoint_secretsmanager_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do secretsmanager."
  value       = flatten(aws_vpc_endpoint.secretsmanager.*.network_interface_ids)
}

output "vpc_endpoint_secretsmanager_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do secretsmanager."
  value       = flatten(aws_vpc_endpoint.secretsmanager.*.dns_entry)
}

output "vpc_endpoint_ssm_id" {
  description = "O ID do VPC endpoint para SSM"
  value       = concat(aws_vpc_endpoint.ssm.*.id, [""])[0]
}

output "vpc_endpoint_ssm_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do SSM."
  value       = flatten(aws_vpc_endpoint.ssm.*.network_interface_ids)
}

output "vpc_endpoint_ssm_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do SSM."
  value       = flatten(aws_vpc_endpoint.ssm.*.dns_entry)
}

output "vpc_endpoint_ssmmessages_id" {
  description = "O ID do VPC endpoint para SSMMESSAGES"
  value       = concat(aws_vpc_endpoint.ssmmessages.*.id, [""])[0]
}

output "vpc_endpoint_ssmmessages_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do SSMMESSAGES."
  value       = flatten(aws_vpc_endpoint.ssmmessages.*.network_interface_ids)
}

output "vpc_endpoint_ssmmessages_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do SSMMESSAGES."
  value       = flatten(aws_vpc_endpoint.ssmmessages.*.dns_entry)
}

output "vpc_endpoint_ec2_id" {
  description = "O ID do VPC endpoint para EC2"
  value       = concat(aws_vpc_endpoint.ec2.*.id, [""])[0]
}

output "vpc_endpoint_ec2_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do EC2"
  value       = flatten(aws_vpc_endpoint.ec2.*.network_interface_ids)
}

output "vpc_endpoint_ec2_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do EC2."
  value       = flatten(aws_vpc_endpoint.ec2.*.dns_entry)
}

output "vpc_endpoint_ec2messages_id" {
  description = "O ID do VPC endpoint para EC2MESSAGES"
  value       = concat(aws_vpc_endpoint.ec2messages.*.id, [""])[0]
}

output "vpc_endpoint_ec2messages_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do EC2MESSAGES"
  value       = flatten(aws_vpc_endpoint.ec2messages.*.network_interface_ids)
}

output "vpc_endpoint_ec2messages_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do EC2MESSAGES."
  value       = flatten(aws_vpc_endpoint.ec2messages.*.dns_entry)
}

output "vpc_endpoint_ec2_autoscaling_id" {
  description = "O ID do VPC endpoint para EC2 Autoscaling"
  value       = concat(aws_vpc_endpoint.ec2_autoscaling.*.id, [""])[0]
}

output "vpc_endpoint_ec2_autoscaling_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do EC2 Autoscaling"
  value       = flatten(aws_vpc_endpoint.ec2_autoscaling.*.network_interface_ids)
}

output "vpc_endpoint_ec2_autoscaling_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do EC2 Autoscaling."
  value       = flatten(aws_vpc_endpoint.ec2_autoscaling.*.dns_entry)
}

output "vpc_endpoint_transferserver_id" {
  description = "O ID do VPC endpoint para transferserver"
  value       = concat(aws_vpc_endpoint.transferserver.*.id, [""])[0]
}

output "vpc_endpoint_transferserver_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do transferserver."
  value       = flatten(aws_vpc_endpoint.transferserver.*.network_interface_ids)
}

output "vpc_endpoint_transferserver_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do transferserver."
  value       = flatten(aws_vpc_endpoint.transferserver.*.dns_entry)
}

output "vpc_endpoint_glue_id" {
  description = "O ID do VPC endpoint para Glue"
  value       = concat(aws_vpc_endpoint.glue.*.id, [""])[0]
}

output "vpc_endpoint_glue_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Glue."
  value       = flatten(aws_vpc_endpoint.glue.*.network_interface_ids)
}

output "vpc_endpoint_glue_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Glue."
  value       = flatten(aws_vpc_endpoint.glue.*.dns_entry)
}

output "vpc_endpoint_kms_id" {
  description = "O ID do VPC endpoint para KMS"
  value       = concat(aws_vpc_endpoint.kms.*.id, [""])[0]
}

output "vpc_endpoint_kms_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do KMS."
  value       = flatten(aws_vpc_endpoint.kms.*.network_interface_ids)
}

output "vpc_endpoint_kms_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do KMS."
  value       = flatten(aws_vpc_endpoint.kms.*.dns_entry)
}

output "vpc_endpoint_kinesis_firehose_id" {
  description = "O ID do VPC endpoint para Kinesis Firehose"
  value       = concat(aws_vpc_endpoint.kinesis_firehose.*.id, [""])[0]
}

output "vpc_endpoint_kinesis_firehose_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Kinesis Firehose."
  value       = flatten(aws_vpc_endpoint.kinesis_firehose.*.network_interface_ids)
}

output "vpc_endpoint_kinesis_firehose_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Kinesis Firehose."
  value       = flatten(aws_vpc_endpoint.kinesis_firehose.*.dns_entry)
}

output "vpc_endpoint_kinesis_streams_id" {
  description = "O ID do VPC endpoint para Kinesis Streams"
  value       = concat(aws_vpc_endpoint.kinesis_streams.*.id, [""])[0]
}

output "vpc_endpoint_kinesis_streams_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Kinesis Streams."
  value       = flatten(aws_vpc_endpoint.kinesis_streams.*.network_interface_ids)
}

output "vpc_endpoint_kinesis_streams_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Kinesis Streams."
  value       = flatten(aws_vpc_endpoint.kinesis_streams.*.dns_entry)
}

output "vpc_endpoint_ecr_api_id" {
  description = "O ID do VPC endpoint para ECR API"
  value       = concat(aws_vpc_endpoint.ecr_api.*.id, [""])[0]
}

output "vpc_endpoint_ecr_api_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do ECR API."
  value       = flatten(aws_vpc_endpoint.ecr_api.*.network_interface_ids)
}

output "vpc_endpoint_ecr_api_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do ECR API."
  value       = flatten(aws_vpc_endpoint.ecr_api.*.dns_entry)
}

output "vpc_endpoint_ecr_dkr_id" {
  description = "O ID do VPC endpoint para ECR DKR"
  value       = concat(aws_vpc_endpoint.ecr_dkr.*.id, [""])[0]
}

output "vpc_endpoint_ecr_dkr_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do ECR DKR."
  value       = flatten(aws_vpc_endpoint.ecr_dkr.*.network_interface_ids)
}

output "vpc_endpoint_ecr_dkr_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do ECR DKR."
  value       = flatten(aws_vpc_endpoint.ecr_dkr.*.dns_entry)
}

output "vpc_endpoint_apigw_id" {
  description = "O ID do VPC endpoint para APIGW"
  value       = concat(aws_vpc_endpoint.apigw.*.id, [""])[0]
}

output "vpc_endpoint_apigw_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do APIGW."
  value       = flatten(aws_vpc_endpoint.apigw.*.network_interface_ids)
}

output "vpc_endpoint_apigw_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do APIGW."
  value       = flatten(aws_vpc_endpoint.apigw.*.dns_entry)
}

output "vpc_endpoint_ecs_id" {
  description = "O ID do VPC endpoint para ECS"
  value       = concat(aws_vpc_endpoint.ecs.*.id, [""])[0]
}

output "vpc_endpoint_ecs_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do ECS."
  value       = flatten(aws_vpc_endpoint.ecs.*.network_interface_ids)
}

output "vpc_endpoint_ecs_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do ECS."
  value       = flatten(aws_vpc_endpoint.ecs.*.dns_entry)
}

output "vpc_endpoint_ecs_agent_id" {
  description = "O ID do VPC endpoint para ECS Agent"
  value       = concat(aws_vpc_endpoint.ecs_agent.*.id, [""])[0]
}

output "vpc_endpoint_ecs_agent_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do ECS Agent."
  value       = flatten(aws_vpc_endpoint.ecs_agent.*.network_interface_ids)
}

output "vpc_endpoint_ecs_agent_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do ECS Agent."
  value       = flatten(aws_vpc_endpoint.ecs_agent.*.dns_entry)
}

output "vpc_endpoint_ecs_telemetry_id" {
  description = "O ID do VPC endpoint para ECS Telemetry"
  value       = concat(aws_vpc_endpoint.ecs_telemetry.*.id, [""])[0]
}

output "vpc_endpoint_ecs_telemetry_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do ECS Telemetry."
  value       = flatten(aws_vpc_endpoint.ecs_telemetry.*.network_interface_ids)
}

output "vpc_endpoint_ecs_telemetry_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do ECS Telemetry."
  value       = flatten(aws_vpc_endpoint.ecs_telemetry.*.dns_entry)
}

output "vpc_endpoint_sns_id" {
  description = "O ID do VPC endpoint para SNS"
  value       = concat(aws_vpc_endpoint.sns.*.id, [""])[0]
}

output "vpc_endpoint_sns_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do SNS."
  value       = flatten(aws_vpc_endpoint.sns.*.network_interface_ids)
}

output "vpc_endpoint_sns_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do SNS."
  value       = flatten(aws_vpc_endpoint.sns.*.dns_entry)
}

output "vpc_endpoint_monitoring_id" {
  description = "O ID do VPC endpoint para CloudWatch Monitoring"
  value       = concat(aws_vpc_endpoint.monitoring.*.id, [""])[0]
}

output "vpc_endpoint_monitoring_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do CloudWatch Monitoring."
  value       = flatten(aws_vpc_endpoint.monitoring.*.network_interface_ids)
}

output "vpc_endpoint_monitoring_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do CloudWatch Monitoring."
  value       = flatten(aws_vpc_endpoint.monitoring.*.dns_entry)
}

output "vpc_endpoint_logs_id" {
  description = "O ID do VPC endpoint para CloudWatch Logs"
  value       = concat(aws_vpc_endpoint.logs.*.id, [""])[0]
}

output "vpc_endpoint_logs_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do CloudWatch Logs."
  value       = flatten(aws_vpc_endpoint.logs.*.network_interface_ids)
}

output "vpc_endpoint_logs_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do CloudWatch Logs."
  value       = flatten(aws_vpc_endpoint.logs.*.dns_entry)
}

output "vpc_endpoint_events_id" {
  description = "O ID do VPC endpoint para CloudWatch Events"
  value       = concat(aws_vpc_endpoint.events.*.id, [""])[0]
}

output "vpc_endpoint_events_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do CloudWatch Events."
  value       = flatten(aws_vpc_endpoint.events.*.network_interface_ids)
}

output "vpc_endpoint_events_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do CloudWatch Events."
  value       = flatten(aws_vpc_endpoint.events.*.dns_entry)
}

output "vpc_endpoint_elasticloadbalancing_id" {
  description = "O ID do VPC endpoint para Elastic Load Balancing"
  value       = concat(aws_vpc_endpoint.elasticloadbalancing.*.id, [""])[0]
}

output "vpc_endpoint_elasticloadbalancing_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Elastic Load Balancing."
  value       = flatten(aws_vpc_endpoint.elasticloadbalancing.*.network_interface_ids)
}

output "vpc_endpoint_elasticloadbalancing_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Elastic Load Balancing."
  value       = flatten(aws_vpc_endpoint.elasticloadbalancing.*.dns_entry)
}

output "vpc_endpoint_cloudtrail_id" {
  description = "O ID do VPC endpoint para CloudTrail"
  value       = concat(aws_vpc_endpoint.cloudtrail.*.id, [""])[0]
}

output "vpc_endpoint_cloudtrail_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do CloudTrail."
  value       = flatten(aws_vpc_endpoint.cloudtrail.*.network_interface_ids)
}

output "vpc_endpoint_cloudtrail_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do CloudTrail."
  value       = flatten(aws_vpc_endpoint.cloudtrail.*.dns_entry)
}

output "vpc_endpoint_sts_id" {
  description = "O ID do VPC endpoint para STS"
  value       = concat(aws_vpc_endpoint.sts.*.id, [""])[0]
}

output "vpc_endpoint_sts_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do STS."
  value       = flatten(aws_vpc_endpoint.sts.*.network_interface_ids)
}

output "vpc_endpoint_sts_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do STS."
  value       = flatten(aws_vpc_endpoint.sts.*.dns_entry)
}

output "vpc_endpoint_cloudformation_id" {
  description = "O ID do VPC endpoint para Cloudformation"
  value       = concat(aws_vpc_endpoint.cloudformation.*.id, [""])[0]
}

output "vpc_endpoint_cloudformation_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Cloudformation."
  value       = flatten(aws_vpc_endpoint.cloudformation.*.network_interface_ids)
}

output "vpc_endpoint_cloudformation_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Cloudformation."
  value       = flatten(aws_vpc_endpoint.cloudformation.*.dns_entry)
}
output "vpc_endpoint_codepipeline_id" {
  description = "O ID do VPC endpoint para CodePipeline"
  value       = concat(aws_vpc_endpoint.codepipeline.*.id, [""])[0]
}

output "vpc_endpoint_codepipeline_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do CodePipeline."
  value       = flatten(aws_vpc_endpoint.codepipeline.*.network_interface_ids)
}

output "vpc_endpoint_codepipeline_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do CodePipeline."
  value       = flatten(aws_vpc_endpoint.codepipeline.*.dns_entry)
}
output "vpc_endpoint_appmesh_envoy_management_id" {
  description = "O ID do VPC endpoint para AppMesh"
  value       = concat(aws_vpc_endpoint.appmesh_envoy_management.*.id, [""])[0]
}

output "vpc_endpoint_appmesh_envoy_management_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do AppMesh."
  value       = flatten(aws_vpc_endpoint.appmesh_envoy_management.*.network_interface_ids)
}

output "vpc_endpoint_appmesh_envoy_management_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do AppMesh."
  value       = flatten(aws_vpc_endpoint.appmesh_envoy_management.*.dns_entry)
}
output "vpc_endpoint_servicecatalog_id" {
  description = "O ID do VPC endpoint para Service Catalog"
  value       = concat(aws_vpc_endpoint.servicecatalog.*.id, [""])[0]
}

output "vpc_endpoint_servicecatalog_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Service Catalog."
  value       = flatten(aws_vpc_endpoint.servicecatalog.*.network_interface_ids)
}

output "vpc_endpoint_servicecatalog_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Service Catalog."
  value       = flatten(aws_vpc_endpoint.servicecatalog.*.dns_entry)
}
output "vpc_endpoint_storagegateway_id" {
  description = "O ID do VPC endpoint para Storage Gateway"
  value       = concat(aws_vpc_endpoint.storagegateway.*.id, [""])[0]
}

output "vpc_endpoint_storagegateway_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Storage Gateway."
  value       = flatten(aws_vpc_endpoint.storagegateway.*.network_interface_ids)
}

output "vpc_endpoint_storagegateway_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Storage Gateway."
  value       = flatten(aws_vpc_endpoint.storagegateway.*.dns_entry)
}
output "vpc_endpoint_transfer_id" {
  description = "O ID do VPC endpoint para Transfer"
  value       = concat(aws_vpc_endpoint.transfer.*.id, [""])[0]
}

output "vpc_endpoint_transfer_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Transfer."
  value       = flatten(aws_vpc_endpoint.transfer.*.network_interface_ids)
}

output "vpc_endpoint_transfer_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Transfer."
  value       = flatten(aws_vpc_endpoint.transfer.*.dns_entry)
}
output "vpc_endpoint_sagemaker_api_id" {
  description = "O ID do VPC endpoint para SageMaker API"
  value       = concat(aws_vpc_endpoint.sagemaker_api.*.id, [""])[0]
}

output "vpc_endpoint_sagemaker_api_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do SageMaker API."
  value       = flatten(aws_vpc_endpoint.sagemaker_api.*.network_interface_ids)
}

output "vpc_endpoint_sagemaker_api_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do SageMaker API."
  value       = flatten(aws_vpc_endpoint.sagemaker_api.*.dns_entry)
}

output "vpc_endpoint_sagemaker_runtime_id" {
  description = "O ID do VPC endpoint para SageMaker Runtime"
  value       = concat(aws_vpc_endpoint.sagemaker_runtime.*.id, [""])[0]
}

output "vpc_endpoint_sagemaker_runtime_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do SageMaker Runtime."
  value       = flatten(aws_vpc_endpoint.sagemaker_runtime.*.network_interface_ids)
}

output "vpc_endpoint_sagemaker_runtime_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do SageMaker Runtime."
  value       = flatten(aws_vpc_endpoint.sagemaker_runtime.*.dns_entry)
}

output "vpc_endpoint_appstream_api_id" {
  description = "O ID do VPC endpoint para AppStream API"
  value       = concat(aws_vpc_endpoint.appstream_api.*.id, [""])[0]
}

output "vpc_endpoint_appstream_api_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do AppStream API."
  value       = flatten(aws_vpc_endpoint.appstream_api.*.network_interface_ids)
}

output "vpc_endpoint_appstream_api_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do AppStream API."
  value       = flatten(aws_vpc_endpoint.appstream_api.*.dns_entry)
}

output "vpc_endpoint_appstream_streaming_id" {
  description = "O ID do VPC endpoint para AppStream Streaming"
  value       = concat(aws_vpc_endpoint.appstream_streaming.*.id, [""])[0]
}

output "vpc_endpoint_appstream_streaming_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do AppStream Streaming."
  value       = flatten(aws_vpc_endpoint.appstream_streaming.*.network_interface_ids)
}

output "vpc_endpoint_appstream_streaming_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do AppStream Streaming."
  value       = flatten(aws_vpc_endpoint.appstream_streaming.*.dns_entry)
}

output "vpc_endpoint_athena_id" {
  description = "O ID do VPC endpoint para Athena"
  value       = concat(aws_vpc_endpoint.athena.*.id, [""])[0]
}

output "vpc_endpoint_athena_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Athena."
  value       = flatten(aws_vpc_endpoint.athena.*.network_interface_ids)
}

output "vpc_endpoint_athena_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Athena."
  value       = flatten(aws_vpc_endpoint.athena.*.dns_entry)
}

output "vpc_endpoint_rekognition_id" {
  description = "O ID do VPC endpoint para Rekognition"
  value       = concat(aws_vpc_endpoint.rekognition.*.id, [""])[0]
}

output "vpc_endpoint_rekognition_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Rekognition."
  value       = flatten(aws_vpc_endpoint.rekognition.*.network_interface_ids)
}

output "vpc_endpoint_rekognition_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Rekognition."
  value       = flatten(aws_vpc_endpoint.rekognition.*.dns_entry)
}

output "vpc_endpoint_efs_id" {
  description = "O ID do VPC endpoint para EFS"
  value       = concat(aws_vpc_endpoint.efs.*.id, [""])[0]
}

output "vpc_endpoint_efs_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do EFS."
  value       = flatten(aws_vpc_endpoint.efs.*.network_interface_ids)
}

output "vpc_endpoint_efs_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do EFS."
  value       = flatten(aws_vpc_endpoint.efs.*.dns_entry)
}

output "vpc_endpoint_cloud_directory_id" {
  description = "O ID do VPC endpoint para Cloud Directory"
  value       = concat(aws_vpc_endpoint.cloud_directory.*.id, [""])[0]
}

output "vpc_endpoint_cloud_directory_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Cloud Directory."
  value       = flatten(aws_vpc_endpoint.cloud_directory.*.network_interface_ids)
}

output "vpc_endpoint_cloud_directory_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Cloud Directory."
  value       = flatten(aws_vpc_endpoint.cloud_directory.*.dns_entry)
}

output "vpc_endpoint_elasticmapreduce_id" {
  description = "O ID do VPC endpoint para EMR"
  value       = concat(aws_vpc_endpoint.emr.*.id, [""])[0]
}

output "vpc_endpoint_elasticmapreduce_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do EMR."
  value       = flatten(aws_vpc_endpoint.emr.*.network_interface_ids)
}

output "vpc_endpoint_elasticmapreduce_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do EMR."
  value       = flatten(aws_vpc_endpoint.emr.*.dns_entry)
}

output "vpc_endpoint_sms_id" {
  description = "O ID do VPC endpoint para SMS"
  value       = concat(aws_vpc_endpoint.sms.*.id, [""])[0]
}

output "vpc_endpoint_sms_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do SMS."
  value       = flatten(aws_vpc_endpoint.sms.*.network_interface_ids)
}

output "vpc_endpoint_sms_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do SMS."
  value       = flatten(aws_vpc_endpoint.sms.*.dns_entry)
}

output "vpc_endpoint_states_id" {
  description = "O ID do VPC endpoint para Step Function"
  value       = concat(aws_vpc_endpoint.states.*.id, [""])[0]
}

output "vpc_endpoint_states_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Step Function."
  value       = flatten(aws_vpc_endpoint.states.*.network_interface_ids)
}

output "vpc_endpoint_states_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Step Function."
  value       = flatten(aws_vpc_endpoint.states.*.dns_entry)
}

output "vpc_endpoint_elastic_inference_runtime_id" {
  description = "O ID do VPC endpoint para Elastic Inference Runtime"
  value       = concat(aws_vpc_endpoint.elastic_inference_runtime.*.id, [""])[0]
}

output "vpc_endpoint_elastic_inference_runtime_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Elastic Inference Runtime."
  value       = flatten(aws_vpc_endpoint.elastic_inference_runtime.*.network_interface_ids)
}

output "vpc_endpoint_elastic_inference_runtime_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Elastic Inference Runtime."
  value       = flatten(aws_vpc_endpoint.elastic_inference_runtime.*.dns_entry)
}

output "vpc_endpoint_elasticbeanstalk_id" {
  description = "O ID do VPC endpoint para Elastic Beanstalk"
  value       = concat(aws_vpc_endpoint.elasticbeanstalk.*.id, [""])[0]
}

output "vpc_endpoint_elasticbeanstalk_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Elastic Beanstalk."
  value       = flatten(aws_vpc_endpoint.elasticbeanstalk.*.network_interface_ids)
}

output "vpc_endpoint_elasticbeanstalk_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Elastic Beanstalk."
  value       = flatten(aws_vpc_endpoint.elasticbeanstalk.*.dns_entry)
}

output "vpc_endpoint_elasticbeanstalk_health_id" {
  description = "O ID do VPC endpoint para Elastic Beanstalk Health"
  value       = concat(aws_vpc_endpoint.elasticbeanstalk_health.*.id, [""])[0]
}

output "vpc_endpoint_elasticbeanstalk_health_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Elastic Beanstalk Health."
  value       = flatten(aws_vpc_endpoint.elasticbeanstalk_health.*.network_interface_ids)
}

output "vpc_endpoint_elasticbeanstalk_health_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Elastic Beanstalk Health."
  value       = flatten(aws_vpc_endpoint.elasticbeanstalk_health.*.dns_entry)
}

output "vpc_endpoint_workspaces_id" {
  description = "O ID do VPC endpoint para Workspaces"
  value       = concat(aws_vpc_endpoint.workspaces.*.id, [""])[0]
}

output "vpc_endpoint_workspaces_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Workspaces."
  value       = flatten(aws_vpc_endpoint.workspaces.*.network_interface_ids)
}

output "vpc_endpoint_workspaces_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Workspaces."
  value       = flatten(aws_vpc_endpoint.workspaces.*.dns_entry)
}

output "vpc_endpoint_auto_scaling_plans_id" {
  description = "O ID do VPC endpoint para Auto Scaling Plans"
  value       = concat(aws_vpc_endpoint.auto_scaling_plans.*.id, [""])[0]
}

output "vpc_endpoint_auto_scaling_plans_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Auto Scaling Plans."
  value       = flatten(aws_vpc_endpoint.auto_scaling_plans.*.network_interface_ids)
}

output "vpc_endpoint_auto_scaling_plans_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Auto Scaling Plans."
  value       = flatten(aws_vpc_endpoint.auto_scaling_plans.*.dns_entry)
}

output "vpc_endpoint_ebs_id" {
  description = "O ID do VPC endpoint para EBS"
  value       = concat(aws_vpc_endpoint.ebs.*.id, [""])[0]
}

output "vpc_endpoint_ebs_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do EBS."
  value       = flatten(aws_vpc_endpoint.ebs.*.network_interface_ids)
}

output "vpc_endpoint_ebs_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do EBS."
  value       = flatten(aws_vpc_endpoint.ebs.*.dns_entry)
}

output "vpc_endpoint_qldb_session_id" {
  description = "O ID do VPC endpoint para QLDB Session"
  value       = concat(aws_vpc_endpoint.qldb_session.*.id, [""])[0]
}

output "vpc_endpoint_qldb_session_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do QLDB Session."
  value       = flatten(aws_vpc_endpoint.qldb_session.*.network_interface_ids)
}

output "vpc_endpoint_qldb_session_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do QLDB Session."
  value       = flatten(aws_vpc_endpoint.qldb_session.*.dns_entry)
}

output "vpc_endpoint_datasync_id" {
  description = "O ID do VPC endpoint para DataSync"
  value       = concat(aws_vpc_endpoint.datasync.*.id, [""])[0]
}

output "vpc_endpoint_datasync_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do DataSync."
  value       = flatten(aws_vpc_endpoint.datasync.*.network_interface_ids)
}

output "vpc_endpoint_datasync_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do DataSync."
  value       = flatten(aws_vpc_endpoint.datasync.*.dns_entry)
}

output "vpc_endpoint_access_analyzer_id" {
  description = "O ID do VPC endpoint para Access Analyzer"
  value       = concat(aws_vpc_endpoint.access_analyzer.*.id, [""])[0]
}

output "vpc_endpoint_access_analyzer_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Access Analyzer."
  value       = flatten(aws_vpc_endpoint.access_analyzer.*.network_interface_ids)
}

output "vpc_endpoint_access_analyzer_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Access Analyzer."
  value       = flatten(aws_vpc_endpoint.access_analyzer.*.dns_entry)
}

output "vpc_endpoint_acm_pca_id" {
  description = "O ID do VPC endpoint para ACM PCA"
  value       = concat(aws_vpc_endpoint.acm_pca.*.id, [""])[0]
}

output "vpc_endpoint_acm_pca_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do ACM PCA."
  value       = flatten(aws_vpc_endpoint.acm_pca.*.network_interface_ids)
}

output "vpc_endpoint_acm_pca_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do ACM PCA."
  value       = flatten(aws_vpc_endpoint.acm_pca.*.dns_entry)
}

output "vpc_endpoint_ses_id" {
  description = "O ID do VPC endpoint para SES"
  value       = concat(aws_vpc_endpoint.ses.*.id, [""])[0]
}

output "vpc_endpoint_ses_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do SES."
  value       = flatten(aws_vpc_endpoint.ses.*.network_interface_ids)
}

output "vpc_endpoint_ses_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do SES."
  value       = flatten(aws_vpc_endpoint.ses.*.dns_entry)
}

output "vpc_endpoint_textract_id" {
  description = "O ID do VPC endpoint para Textract"
  value       = concat(aws_vpc_endpoint.textract.*.id, [""])[0]
}

output "vpc_endpoint_textract_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Textract."
  value       = flatten(aws_vpc_endpoint.textract.*.network_interface_ids)
}

output "vpc_endpoint_textract_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Textract."
  value       = flatten(aws_vpc_endpoint.textract.*.dns_entry)
}

output "vpc_endpoint_codeartifact_api_id" {
  description = "O ID do VPC endpoint para Codeartifact API"
  value       = concat(aws_vpc_endpoint.codeartifact_api.*.id, [""])[0]
}

output "vpc_endpoint_codeartifact_api_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Codeartifact API."
  value       = flatten(aws_vpc_endpoint.codeartifact_api.*.network_interface_ids)
}

output "vpc_endpoint_codeartifact_api_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Codeartifact API."
  value       = flatten(aws_vpc_endpoint.codeartifact_api.*.dns_entry)
}

output "vpc_endpoint_codeartifact_repositories_id" {
  description = "O ID do VPC endpoint para Codeartifact repositories"
  value       = concat(aws_vpc_endpoint.codeartifact_repositories.*.id, [""])[0]
}

output "vpc_endpoint_codeartifact_repositories_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do Codeartifact repositories."
  value       = flatten(aws_vpc_endpoint.codeartifact_repositories.*.network_interface_ids)
}

output "vpc_endpoint_codeartifact_repositories_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do Codeartifact repositories."
  value       = flatten(aws_vpc_endpoint.codeartifact_repositories.*.dns_entry)
}

output "vpc_endpoint_dms_id" {
  description = "O ID do VPC endpoint para DMS"
  value       = concat(aws_vpc_endpoint.sns.*.id, [""])[0]
}

output "vpc_endpoint_dms_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do DMS."
  value       = flatten(aws_vpc_endpoint.sns.*.network_interface_ids)
}

output "vpc_endpoint_dms_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do DMS."
  value       = flatten(aws_vpc_endpoint.sns.*.dns_entry)
}

output "vpc_endpoint_rds_id" {
  description = "O ID do VPC endpoint para RDS"
  value       = concat(aws_vpc_endpoint.rds.*.id, [""])[0]
}

output "vpc_endpoint_rds_network_interface_ids" {
  description = "Uma ou mais interfaces de rede para o VPC Endpoint do RDS."
  value       = flatten(aws_vpc_endpoint.rds.*.network_interface_ids)
}

output "vpc_endpoint_rds_dns_entry" {
  description = "As entradas DNS para o VPC Endpoint do RDS."
  value       = flatten(aws_vpc_endpoint.rds.*.dns_entry)
}