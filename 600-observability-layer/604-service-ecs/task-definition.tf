#------------------------------------------------------------------------------
# Task Definition
#------------------------------------------------------------------------------

resource "aws_ecs_task_definition" "ecs_task_definition" {
  family                   = "${module.workspace.organization}-task-definition-${var.prefix}-${module.workspace.environment}"
  network_mode             = "host"
  requires_compatibilities = ["EC2"]
  container_definitions    = <<TASK_DEFINITION
    [
        {
            "name": "elasticsearch",
            "image": "${aws_ecr_repository.openmetadata_repository.repository_url}:elasticsearch",
            "memoryReservation": 1024,
            "portMappings": [
                {
                    "name": "elasticsearch-9200-tcp",
                    "containerPort": 9200,
                    "hostPort": 9200,
                    "protocol": "tcp"
                },
                {
                    "name": "elasticsearch-9300-tcp",
                    "containerPort": 9300,
                    "hostPort": 9300,
                    "protocol": "tcp"
                }
            ],
            "essential": true,
            "environment": [
                {
                    "name": "discovery.type",
                    "value": "single-node"
                },
                {
                    "name": "ES_JAVA_OPTS",
                    "value": "-Xms1024m -Xmx1024m"
                },
                {
                    "name": "xpack.security.enabled",
                    "value": "false"
                }
            ],
            "mountPoints": [
                {
                    "sourceVolume": "es-data",
                    "containerPath": "/usr/share/elasticsearch/data",
                    "readOnly": false
                }
            ],
            "logConfiguration": {
                "logDriver": "awslogs",
                "options": {
                    "awslogs-group": "${aws_cloudwatch_log_group.ecs_log_group.name}",
                    "awslogs-region": "${var.aws_region}",
                    "awslogs-stream-prefix": "elasticsearch"
                }
            },
            "healthCheck": {
                "command": [
                    "CMD-SHELL",
                    "curl -s http://localhost:9200/_cluster/health?pretty | grep status | grep -qE 'green|yellow' || exit 1"
                ],
                "interval": 15,
                "timeout": 10,
                "retries": 10
            }
        },
        {
            "name": "execute-migrate-all",
            "image": "${aws_ecr_repository.openmetadata_repository.repository_url}:server",
            "memoryReservation": 1024,
            "portMappings": [],
            "essential": false,
            "command": [
                "./bootstrap/openmetadata-ops.sh",
                "migrate"
            ],
            "environment": [
                {
                    "name": "AIRFLOW_TIMEOUT",
                    "value": "10"
                },
                {
                    "name": "ELASTICSEARCH_CONNECTION_TIMEOUT_SECS",
                    "value": "5"
                },
                {
                    "name": "RSA_PRIVATE_KEY_FILE_PATH",
                    "value": "\"./conf/private_key.der\""
                },
                {
                    "name": "OM_SUPPORT_URL",
                    "value": "\"https://slack.open-metadata.org\""
                },
                {
                    "name": "OM_JWT_EXPIRY_TIME",
                    "value": "3600"
                },
                {
                    "name": "AIRFLOW_TRUST_STORE_PASSWORD",
                    "value": "\"\""
                },
                {
                    "name": "EVENT_MONITOR_LATENCY",
                    "value": "[]"
                },
                {
                    "name": "EVENT_MONITOR_BATCH_SIZE",
                    "value": "10"
                },
                {
                    "name": "SERVER_PORT",
                    "value": "8585"
                },
                {
                    "name": "SERVER_HOST_API_URL",
                    "value": "http://localhost:8585/api"
                },
                {
                    "name": "SMTP_SERVER_STRATEGY",
                    "value": "\"SMTP_TLS\""
                },
                {
                    "name": "AIRFLOW_TRUST_STORE_PATH",
                    "value": "\"\""
                },
                {
                    "name": "AIRFLOW_USERNAME",
                    "value": "admin"
                },
                {
                    "name": "AUTHENTICATION_PROVIDER",
                    "value": "basic"
                },
                {
                    "name": "AUTHENTICATION_JWT_PRINCIPAL_CLAIMS",
                    "value": "[email,preferred_username,sub]"
                },
                {
                    "name": "AUTHENTICATION_JWT_PRINCIPAL_CLAIMS_MAPPING",
                    "value": "[]"
                },
                {
                    "name": "ELASTICSEARCH_SOCKET_TIMEOUT_SECS",
                    "value": "60"
                },
                {
                    "name": "ELASTICSEARCH_TRUST_STORE_PATH",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_XSS_CSP_POLICY",
                    "value": "\"default-src 'self'\""
                },
                {
                    "name": "WEB_CONF_XSS_PROTECTION_ON",
                    "value": "true"
                },
                {
                    "name": "WEB_CONF_XSS_CSP_REPORT_ONLY_POLICY",
                    "value": "\"\""
                },
                {
                    "name": "JWT_ISSUER",
                    "value": "\"open-metadata.org\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_SECRETS_MANAGER_LOADER",
                    "value": "\"noop\""
                },
                {
                    "name": "OM_SM_REGION",
                    "value": "\"\""
                },
                {
                    "name": "RSA_PUBLIC_KEY_FILE_PATH",
                    "value": "\"./conf/public_key.der\""
                },
                {
                    "name": "OM_SM_ACCESS_KEY",
                    "value": "\"\""
                },
                {
                    "name": "OM_URI",
                    "value": " \"http://localhost:8585\""
                },
                {
                    "name": "WEB_CONF_HSTS_INCLUDE_SUBDOMAINS",
                    "value": "\"true\""
                },
                {
                    "name": "SMTP_SERVER_PORT",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_FRAME_OPTION",
                    "value": "\"SAMEORIGIN\""
                },
                {
                    "name": "WEB_CONF_FRAME_OPTION_ENABLED",
                    "value": "false"
                },
                {
                    "name": "AUTHORIZER_ALLOWED_REGISTRATION_DOMAIN",
                    "value": "[\"all\"]"
                },
                {
                    "name": "AUTHENTICATION_ENABLE_SELF_SIGNUP",
                    "value": "true"
                },
                {
                    "name": "OM_SM_ACCESS_KEY_ID",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_HSTS_PRELOAD",
                    "value": "\"true\""
                },
                {
                    "name": "ELASTICSEARCH_SCHEME",
                    "value": "http"
                },
                {
                    "name": "OPENMETADATA_SERVER_URL",
                    "value": "\"\""
                },
                {
                    "name": "MASK_PASSWORDS_API",
                    "value": "false"
                },
                {
                    "name": "ELASTICSEARCH_BATCH_SIZE",
                    "value": "100"
                },
                {
                    "name": "AUTHORIZER_ENABLE_SECURE_SOCKET",
                    "value": "false"
                },
                {
                    "name": "ELASTICSEARCH_HOST",
                    "value": " localhost"
                },
                {
                    "name": "SMTP_SERVER_ENDPOINT",
                    "value": "\"\""
                },
                {
                    "name": "AUTHENTICATION_AUTHORITY",
                    "value": "https://accounts.google.com"
                },
                {
                    "name": "AUTHORIZER_REQUEST_FILTER",
                    "value": "org.openmetadata.service.security.JwtFilter"
                },
                {
                    "name": "JWT_KEY_ID",
                    "value": "\"Gb389a-9f76-gdjs-a92j-0242bk94356\""
                },
                {
                    "name": "MIGRATION_LIMIT_PARAM",
                    "value": "1200"
                },
                {
                    "name": "WEB_CONF_REFERRER_POLICY_OPTION",
                    "value": "\"SAME_ORIGIN\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_ENDPOINT",
                    "value": "http://localhost:8080"
                },
                {
                    "name": "AUTHORIZER_ENABLE_SMTP",
                    "value": "false"
                },
                {
                    "name": "AUTHORIZER_ENFORCE_PRINCIPAL_DOMAIN",
                    "value": "false"
                },
                {
                    "name": "AUTHENTICATION_PUBLIC_KEYS",
                    "value": "[http://localhost:8585/api/v1/system/config/jwks]"
                },
                {
                    "name": "WEB_CONF_PERMISSION_POLICY_ENABLED",
                    "value": "false"
                },
                {
                    "name": "SEARCH_TYPE",
                    "value": " \"elasticsearch\""
                },
                {
                    "name": "DB_PORT",
                    "value": "5432"
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_HEALTH_CHECK_INTERVAL",
                    "value": "300"
                },
                {
                    "name": "WEB_CONF_XSS_CSP_ENABLED",
                    "value": "false"
                },
                {
                    "name": "WEB_CONF_PRAGMA",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_REFERRER_POLICY_ENABLED",
                    "value": "false"
                },
                {
                    "name": "OPENMETADATA_CLUSTER_NAME",
                    "value": "\"ec2-cluster-openmetadata\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_CLASS_NAME",
                    "value": "\"org.openmetadata.service.clients.pipeline.airflow.AirflowRESTClient\""
                },
                {
                    "name": "OM_MAX_FAILED_LOGIN_ATTEMPTS",
                    "value": "3"
                },
                {
                    "name": "WEB_CONF_URI_PATH",
                    "value": "\"/api\""
                },
                {
                    "name": "WEB_CONF_HSTS_ENABLED",
                    "value": "false"
                },
                {
                    "name": "ELASTICSEARCH_PASSWORD",
                    "value": "\"\""
                },
                {
                    "name": "AUTHORIZER_ADMIN_PRINCIPALS",
                    "value": "[admin]"
                },
                {
                    "name": "AUTHENTICATION_CALLBACK_URL",
                    "value": "\"\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_VERIFY_SSL",
                    "value": "\"no-ssl\""
                },
                {
                    "name": "WEB_CONF_CACHE_CONTROL",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_CONTENT_TYPE_OPTIONS_ENABLED",
                    "value": "false"
                },
                {
                    "name": "EVENT_MONITOR_PATH_PATTERN",
                    "value": "[\"/api/v1/tables/*\", \"/api/v1/health-check\"]"
                },
                {
                    "name": "ELASTICSEARCH_PORT",
                    "value": "9200"
                },
                {
                    "name": "LOG_LEVEL",
                    "value": "INFO"
                },
                {
                    "name": "OM_EMAIL_ENTITY",
                    "value": "\"OpenMetadata\""
                },
                {
                    "name": "OM_RESOURCE_PACKAGES",
                    "value": "[]"
                },
                {
                    "name": "ELASTICSEARCH_INDEX_MAPPING_LANG",
                    "value": "EN"
                },
                {
                    "name": "SECRET_MANAGER",
                    "value": "db"
                },
                {
                    "name": "CUSTOM_OIDC_AUTHENTICATION_PROVIDER_NAME",
                    "value": "\"\""
                },
                {
                    "name": "OPENMETADATA_HEAP_OPTS",
                    "value": "-Xmx1G -Xms1G"
                },
                {
                    "name": "ELASTICSEARCH_USER",
                    "value": "\"\""
                },
                {
                    "name": "AUTHORIZER_INGESTION_PRINCIPALS",
                    "value": "[ingestion-bot]"
                },
                {
                    "name": "WEB_CONF_FRAME_ORIGIN",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_HSTS_MAX_AGE",
                    "value": "\"365 days\""
                },
                {
                    "name": "ELASTICSEARCH_KEEP_ALIVE_TIMEOUT_SECS",
                    "value": "600"
                },
                {
                    "name": "AUTHORIZER_CLASS_NAME",
                    "value": "org.openmetadata.service.security.DefaultAuthorizer"
                },
                {
                    "name": "SMTP_SERVER_PWD",
                    "value": "\"\""
                },
                {
                    "name": "OPENMETADATA_SMTP_SENDER_MAIL",
                    "value": "\"\""
                },
                {
                    "name": "AUTHORIZER_PRINCIPAL_DOMAIN",
                    "value": "\"open-metadata.org\""
                },
                {
                    "name": "SMTP_SERVER_USERNAME",
                    "value": "\"\""
                },
                {
                    "name": "OM_EXTENSIONS",
                    "value": "[]"
                },
                {
                    "name": "OM_LOGIN_ACCESS_BLOCK_TIME",
                    "value": "600"
                },
                {
                    "name": "WEB_CONF_PERMISSION_POLICY_OPTION",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_XSS_PROTECTION_BLOCK",
                    "value": "true"
                },
                {
                    "name": "ELASTICSEARCH_TRUST_STORE_PASSWORD",
                    "value": "\"\""
                },
                {
                    "name": "DB_DRIVER_CLASS",
                    "value": "org.postgresql.Driver"
                },
                {
                    "name": "DB_USE_SSL",
                    "value": "false"
                },
                {
                    "name": "DB_SCHEME",
                    "value": "postgresql"
                },
                {
                    "name": "OM_DATABASE",
                    "value": "${local.rds_db_name}"
                },
                {
                    "name": "DB_HOST",
                    "value": "${local.rds_db_host}"
                },
                {
                    "name": "DB_USER",
                    "value": "${local.secret_user}"
                },
                {
                    "name": "DB_USER_PASSWORD",
                    "value": "${local.secret_pass}"
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_HOST_IP",
                    "value": "\"\""
                },
                {
                    "name": "PIPELINE_SERVICE_IP_INFO_ENABLED",
                    "value": "false"
                },
                {
                    "name": "AIRFLOW_PASSWORD",
                    "value": "admin"
                },
                {
                    "name": "AUTHENTICATION_CLIENT_ID",
                    "value": "\"\""
                },
                {
                    "name": "EVENT_MONITOR",
                    "value": "prometheus"
                },
                {
                    "name": "WEB_CONF_XSS_PROTECTION_ENABLED",
                    "value": "false"
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_SSL_CERT_PATH",
                    "value": "\"\""
                },
                {
                    "name": "FERNET_KEY",
                    "value": "jJ/9sz0g0OHxsfxOoSfdFdmk3ysNmPRnH3TUAbz3IHA="
                },
                {
                    "name": "SERVER_ADMIN_PORT",
                    "value": "8586"
                }
            ],
            "dependsOn": [
                {
                    "containerName": "elasticsearch",
                    "condition": "HEALTHY"
                }
            ],
            "logConfiguration": {
                "logDriver": "awslogs",
                "options": {
                    "awslogs-group": "${aws_cloudwatch_log_group.ecs_log_group.name}",
                    "awslogs-region": "${var.aws_region}",
                    "awslogs-stream-prefix": "execute-migrate-all"
                }
            }
        },
        {
            "name": "ingestion",
            "image": "${aws_ecr_repository.openmetadata_repository.repository_url}:ingestion",
            "memoryReservation": 1024,
            "portMappings": [
                {
                    "name": "ingestion-8080-tcp",
                    "containerPort": 8080,
                    "hostPort": 8080,
                    "protocol": "tcp"
                }
            ],
            "essential": true,
            "entryPoint": [
                "/bin/bash"
            ],
            "command": [
                "/opt/airflow/ingestion_dependency.sh"
            ],
            "environment": [
                {
                    "name": "AIRFLOW_DB",
                    "value": "airflow_db"
                },
                {
                    "name": "DB_HOST",
                    "value": "${local.rds_db_host}"
                },
                {
                    "name": "DB_PASSWORD",
                    "value": "${local.secret_pass}"
                },
                {
                    "name": "DB_SCHEME",
                    "value": "postgresql+psycopg2"
                },
                {
                    "name": "DB_PORT",
                    "value": "5432"
                },
                {
                    "name": "DB_USER",
                    "value": "${local.secret_user}"
                },
                {
                    "name": "AIRFLOW__CORE__EXECUTOR",
                    "value": "LocalExecutor"
                },
                {
                    "name": "AIRFLOW__API__AUTH_BACKENDS",
                    "value": "airflow.api.auth.backend.basic_auth"
                },
                {
                    "name": "AIRFLOW__OPENMETADATA_AIRFLOW_APIS__DAG_GENERATED_CONFIGS",
                    "value": "/opt/airflow/dag_generated_configs"
                }
            ],
            "mountPoints": [
                {
                    "sourceVolume": "ingestion-volume-dag-airflow",
                    "containerPath": "/opt/airflow/dag_generated_configs",
                    "readOnly": false
                },
                {
                    "sourceVolume": "ingestion-volume-dags",
                    "containerPath": "/opt/airflow/dags",
                    "readOnly": false
                },
                {
                    "sourceVolume": "ingestion-volume-tmp",
                    "containerPath": "/tmp",
                    "readOnly": false
                }
            ],
            "dependsOn": [
                {
                    "containerName": "elasticsearch",
                    "condition": "START"
                },
                {
                    "containerName": "openmetadata-server",
                    "condition": "START"
                }
            ],
            "logConfiguration": {
                "logDriver": "awslogs",
                "options": {
                    "awslogs-group": "${aws_cloudwatch_log_group.ecs_log_group.name}",
                    "awslogs-region": "${var.aws_region}",
                    "awslogs-stream-prefix": "ingestion"
                }
            }
        },
        {
            "name": "openmetadata-server",
            "image": "${aws_ecr_repository.openmetadata_repository.repository_url}:server",
            "memoryReservation": 1024,
            "portMappings": [
                {
                    "name": "openmetadata-server-8585-tcp",
                    "containerPort": 8585,
                    "hostPort": 8585,
                    "protocol": "tcp"
                },
                {
                    "name": "openmetadata-server-8586-tcp",
                    "containerPort": 8586,
                    "hostPort": 8586,
                    "protocol": "tcp"
                }
            ],
            "essential": true,
            "environment": [
                {
                    "name": "AIRFLOW_TIMEOUT",
                    "value": "10"
                },
                {
                    "name": "ELASTICSEARCH_CONNECTION_TIMEOUT_SECS",
                    "value": "5"
                },
                {
                    "name": "RSA_PRIVATE_KEY_FILE_PATH",
                    "value": "\"./conf/private_key.der\""
                },
                {
                    "name": "OM_SUPPORT_URL",
                    "value": "\"https://slack.open-metadata.org\""
                },
                {
                    "name": "OM_JWT_EXPIRY_TIME",
                    "value": "3600"
                },
                {
                    "name": "AIRFLOW_TRUST_STORE_PASSWORD",
                    "value": "\"\""
                },
                {
                    "name": "EVENT_MONITOR_LATENCY",
                    "value": "[]"
                },
                {
                    "name": "EVENT_MONITOR_BATCH_SIZE",
                    "value": "10"
                },
                {
                    "name": "SERVER_PORT",
                    "value": "8585"
                },
                {
                    "name": "SERVER_HOST_API_URL",
                    "value": "http://localhost:8585/api"
                },
                {
                    "name": "SMTP_SERVER_STRATEGY",
                    "value": "\"SMTP_TLS\""
                },
                {
                    "name": "AIRFLOW_TRUST_STORE_PATH",
                    "value": "\"\""
                },
                {
                    "name": "AIRFLOW_USERNAME",
                    "value": "admin"
                },
                {
                    "name": "AUTHENTICATION_PROVIDER",
                    "value": "basic"
                },
                {
                    "name": "AUTHENTICATION_JWT_PRINCIPAL_CLAIMS",
                    "value": "[email,preferred_username,sub]"
                },
                {
                    "name": "AUTHENTICATION_JWT_PRINCIPAL_CLAIMS_MAPPING",
                    "value": "[]"
                },
                {
                    "name": "ELASTICSEARCH_SOCKET_TIMEOUT_SECS",
                    "value": "60"
                },
                {
                    "name": "ELASTICSEARCH_TRUST_STORE_PATH",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_XSS_CSP_POLICY",
                    "value": "\"default-src 'self'\""
                },
                {
                    "name": "WEB_CONF_XSS_PROTECTION_ON",
                    "value": "true"
                },
                {
                    "name": "WEB_CONF_XSS_CSP_REPORT_ONLY_POLICY",
                    "value": "\"\""
                },
                {
                    "name": "JWT_ISSUER",
                    "value": "\"open-metadata.org\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_SECRETS_MANAGER_LOADER",
                    "value": "\"noop\""
                },
                {
                    "name": "OM_SM_REGION",
                    "value": "\"\""
                },
                {
                    "name": "RSA_PUBLIC_KEY_FILE_PATH",
                    "value": "\"./conf/public_key.der\""
                },
                {
                    "name": "OM_SM_ACCESS_KEY",
                    "value": "\"\""
                },
                {
                    "name": "OM_URI",
                    "value": " \"http://localhost:8585\""
                },
                {
                    "name": "WEB_CONF_HSTS_INCLUDE_SUBDOMAINS",
                    "value": "\"true\""
                },
                {
                    "name": "SMTP_SERVER_PORT",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_FRAME_OPTION",
                    "value": "\"SAMEORIGIN\""
                },
                {
                    "name": "WEB_CONF_FRAME_OPTION_ENABLED",
                    "value": "false"
                },
                {
                    "name": "AUTHORIZER_ALLOWED_REGISTRATION_DOMAIN",
                    "value": "[\"all\"]"
                },
                {
                    "name": "AUTHENTICATION_ENABLE_SELF_SIGNUP",
                    "value": "true"
                },
                {
                    "name": "OM_SM_ACCESS_KEY_ID",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_HSTS_PRELOAD",
                    "value": "\"true\""
                },
                {
                    "name": "ELASTICSEARCH_SCHEME",
                    "value": "http"
                },
                {
                    "name": "OPENMETADATA_SERVER_URL",
                    "value": "\"\""
                },
                {
                    "name": "MASK_PASSWORDS_API",
                    "value": "false"
                },
                {
                    "name": "ELASTICSEARCH_BATCH_SIZE",
                    "value": "100"
                },
                {
                    "name": "AUTHORIZER_ENABLE_SECURE_SOCKET",
                    "value": "false"
                },
                {
                    "name": "ELASTICSEARCH_HOST",
                    "value": " localhost"
                },
                {
                    "name": "SMTP_SERVER_ENDPOINT",
                    "value": "\"\""
                },
                {
                    "name": "AUTHENTICATION_AUTHORITY",
                    "value": "https://accounts.google.com"
                },
                {
                    "name": "AUTHORIZER_REQUEST_FILTER",
                    "value": "org.openmetadata.service.security.JwtFilter"
                },
                {
                    "name": "JWT_KEY_ID",
                    "value": "\"Gb389a-9f76-gdjs-a92j-0242bk94356\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_ENDPOINT",
                    "value": "http://localhost:8080"
                },
                {
                    "name": "AUTHORIZER_ENABLE_SMTP",
                    "value": "false"
                },
                {
                    "name": "AUTHORIZER_ENFORCE_PRINCIPAL_DOMAIN",
                    "value": "false"
                },
                {
                    "name": "AUTHENTICATION_PUBLIC_KEYS",
                    "value": "[http://localhost:8585/api/v1/system/config/jwks]"
                },
                {
                    "name": "SEARCH_TYPE",
                    "value": " \"elasticsearch\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_HEALTH_CHECK_INTERVAL",
                    "value": "300"
                },
                {
                    "name": "WEB_CONF_XSS_CSP_ENABLED",
                    "value": "false"
                },
                {
                    "name": "OPENMETADATA_CLUSTER_NAME",
                    "value": "\"ec2-cluster-openmetadata\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_CLASS_NAME",
                    "value": "\"org.openmetadata.service.clients.pipeline.airflow.AirflowRESTClient\""
                },
                {
                    "name": "OM_MAX_FAILED_LOGIN_ATTEMPTS",
                    "value": "3"
                },
                {
                    "name": "WEB_CONF_PRAGMA",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_URI_PATH",
                    "value": "\"/api\""
                },
                {
                    "name": "WEB_CONF_HSTS_ENABLED",
                    "value": "false"
                },
                {
                    "name": "ELASTICSEARCH_PASSWORD",
                    "value": "\"\""
                },
                {
                    "name": "AUTHORIZER_ADMIN_PRINCIPALS",
                    "value": "[admin]"
                },
                {
                    "name": "AUTHENTICATION_CALLBACK_URL",
                    "value": "\"\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_VERIFY_SSL",
                    "value": "\"no-ssl\""
                },
                {
                    "name": "WEB_CONF_CACHE_CONTROL",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_CONTENT_TYPE_OPTIONS_ENABLED",
                    "value": "false"
                },
                {
                    "name": "EVENT_MONITOR_PATH_PATTERN",
                    "value": "[\"/api/v1/tables/*\", \"/api/v1/health-check\"]"
                },
                {
                    "name": "ELASTICSEARCH_PORT",
                    "value": "9200"
                },
                {
                    "name": "LOG_LEVEL",
                    "value": "INFO"
                },
                {
                    "name": "OM_EMAIL_ENTITY",
                    "value": "\"OpenMetadata\""
                },
                {
                    "name": "OM_RESOURCE_PACKAGES",
                    "value": "[]"
                },
                {
                    "name": "ELASTICSEARCH_INDEX_MAPPING_LANG",
                    "value": "EN"
                },
                {
                    "name": "SECRET_MANAGER",
                    "value": "db"
                },
                {
                    "name": "CUSTOM_OIDC_AUTHENTICATION_PROVIDER_NAME",
                    "value": "\"\""
                },
                {
                    "name": "OPENMETADATA_HEAP_OPTS",
                    "value": "-Xmx1G -Xms1G"
                },
                {
                    "name": "ELASTICSEARCH_USER",
                    "value": "\"\""
                },
                {
                    "name": "AUTHORIZER_INGESTION_PRINCIPALS",
                    "value": "[ingestion-bot]"
                },
                {
                    "name": "WEB_CONF_FRAME_ORIGIN",
                    "value": "\"\""
                },
                {
                    "name": "WEB_CONF_HSTS_MAX_AGE",
                    "value": "\"365 days\""
                },
                {
                    "name": "ELASTICSEARCH_KEEP_ALIVE_TIMEOUT_SECS",
                    "value": "600"
                },
                {
                    "name": "AUTHORIZER_CLASS_NAME",
                    "value": "org.openmetadata.service.security.DefaultAuthorizer"
                },
                {
                    "name": "SMTP_SERVER_PWD",
                    "value": "\"\""
                },
                {
                    "name": "OPENMETADATA_SMTP_SENDER_MAIL",
                    "value": "\"\""
                },
                {
                    "name": "AUTHORIZER_PRINCIPAL_DOMAIN",
                    "value": "\"open-metadata.org\""
                },
                {
                    "name": "SMTP_SERVER_USERNAME",
                    "value": "\"\""
                },
                {
                    "name": "OM_EXTENSIONS",
                    "value": "[]"
                },
                {
                    "name": "OM_LOGIN_ACCESS_BLOCK_TIME",
                    "value": "600"
                },
                {
                    "name": "WEB_CONF_XSS_PROTECTION_BLOCK",
                    "value": "true"
                },
                {
                    "name": "ELASTICSEARCH_TRUST_STORE_PASSWORD",
                    "value": "\"\""
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_HOST_IP",
                    "value": "\"\""
                },
                {
                    "name": "PIPELINE_SERVICE_IP_INFO_ENABLED",
                    "value": "false"
                },
                {
                    "name": "AIRFLOW_PASSWORD",
                    "value": "admin"
                },
                {
                    "name": "AUTHENTICATION_CLIENT_ID",
                    "value": "\"\""
                },
                {
                    "name": "EVENT_MONITOR",
                    "value": "prometheus"
                },
                {
                    "name": "DB_DRIVER_CLASS",
                    "value": "org.postgresql.Driver"
                },
                {
                    "name": "DB_HOST",
                    "value": "${local.rds_db_host}"
                },
                {
                    "name": "DB_PORT",
                    "value": "5432"
                },
                {
                    "name": "DB_USE_SSL",
                    "value": "false"
                },
                {
                    "name": "DB_SCHEME",
                    "value": "postgresql"
                },
                {
                    "name": "DB_USER",
                    "value": "${local.secret_user}"
                },
                {
                    "name": "OM_DATABASE",
                    "value": "${local.rds_db_name}"
                },
                {
                    "name": "DB_USER_PASSWORD",
                    "value": "${local.secret_pass}"
                },
                {
                    "name": "WEB_CONF_XSS_PROTECTION_ENABLED",
                    "value": "false"
                },
                {
                    "name": "PIPELINE_SERVICE_CLIENT_SSL_CERT_PATH",
                    "value": "\"\""
                },
                {
                    "name": "FERNET_KEY",
                    "value": "jJ/9sz0g0OHxsfxOoSfdFdmk3ysNmPRnH3TUAbz3IHA="
                },
                {
                    "name": "SERVER_ADMIN_PORT",
                    "value": "8586"
                }
            ],
            "dependsOn": [
                {
                    "containerName": "elasticsearch",
                    "condition": "HEALTHY"
                },
                {
                    "containerName": "execute-migrate-all",
                    "condition": "SUCCESS"
                }
            ],
            "logConfiguration": {
                "logDriver": "awslogs",
                "options": {
                    "awslogs-group": "${aws_cloudwatch_log_group.ecs_log_group.name}",
                    "awslogs-region": "${var.aws_region}",
                    "awslogs-stream-prefix": "openmetadata-server"
                }
            },
            "healthCheck": {
                "command": [
                    "CMD",
                    "wget",
                    "-q",
                    "--spider",
                    "http://localhost:8586/healthcheck"
                ],
                "interval": 30,
                "timeout": 5,
                "retries": 3
            }
        }
    ]
    TASK_DEFINITION
  volume {
    name = "es-data"
    efs_volume_configuration {
      file_system_id = data.aws_ssm_parameter.ssm_param_elastic_file_system.value
      root_directory = "/"
    }
  }
  volume {
    name = "docker-volume"
    efs_volume_configuration {
      file_system_id = data.aws_ssm_parameter.ssm_param_elastic_file_system.value
      root_directory = "/"
    }
  }
  volume {
    name = "ingestion-volume-dag-airflow"
    efs_volume_configuration {
      file_system_id = data.aws_ssm_parameter.ssm_param_elastic_file_system.value
      root_directory = "/"
    }
  }
  volume {
    name = "ingestion-volume-dags"
    efs_volume_configuration {
      file_system_id = data.aws_ssm_parameter.ssm_param_elastic_file_system.value
      root_directory = "/"
    }
  }
  volume {
    name = "ingestion-volume-tmp"
    efs_volume_configuration {
      file_system_id = data.aws_ssm_parameter.ssm_param_elastic_file_system.value
      root_directory = "/"
    }
  }
}
