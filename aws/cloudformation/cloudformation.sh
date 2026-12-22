#!/usr/bin/env bash

# SECURITYHUB FILTER ON RESOURCETYPE:
# Resource Type = AwsS3Bucket

# FIND IF RESOURCES ARE PART OF A CFN STACK:
aws cloudformation describe-stack-resources --profile default --physical-resource-id "csa-monitor-subscription-event-queue-prod"
aws cloudformation describe-stack-resources --stack-name subscription-service-sns-non-prod --query > resourceTyoe resources.json

# DETECT STACK DRIFT ID:
aws cloudformation detect-stack-drift \
    --profile default --non-prod-invoice-module-apigateway

aws cloudformation detect-stack-drift --stack-name --non-prod-invoice-module-api-gateway

# TO CHECK A DRIFT DETECTION STATUS WITH DRIFT ID:
aws cloudformation describe-stack-drift-detection-status \
    --stack-drift-detection-id "ed757e10-3734-11ec-96df-025238ce98ef"

aws cloudformation describe-stack-resource-drifts \
    --stack-name blueprint-vpc-prod > drifted-resources.json

# FIX STACK DRIFT:
# https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html

aws cloudformation estimate-template-cost --template-body file://proxy.yml

# ALL CLI COMMANDS RELATED TO: "S3 Block Public Access setting should be enabled at the bucket-level"
aws s3api get-public-access-block \
    --bucket aria-dunning-writeoff-handler-prod

aws s3api put-public-access-block \
    --bucket send-sms-gateway-dev-serverlessdeploymentbucket-v2fp73ab0hcg \
    --public-access-block-configuration "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"

aws s3api delete-public-access-block \
    --bucket oplage-monitoring

# Configure default encryption SSE for an existing bucket.
aws s3api put-bucket-encryption \
    --bucket dpp-ban-archive-prod \
    --server-side-encryption-configuration '{"Rules": [{"ApplyServerSideEncryptionByDefault": {"SSEAlgorithm": "AES256"}}]}'

# THE FOLLOWING COMMAND WILL DELETE A BUCKET AND ALL OF ITS CONTENT INCLUDING DIRECTORIES:
aws s3 rb s3://cdktoolkit-stagingbucket-124avb8z9hbdg --force

# THE FOLLOWING COMMAND USES aws-costexplorer OUTPUT TO LIST THE SIZE OF A BUCKET AND THE ITEMS STORED WITHIN.
aws s3api list-objectsV2 --bucket dpp-logs-978605098368-eu-west-1-cfn --output json --query "[sum(Contents[].Size), length(Contents[])]"


# SET RETENTION DAYS:
aws logs put-retention-policy --log-group-name my-logs --retention-in-days 5
# The number of days to retain the log events in the specified log group.
# Possible values are: 1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, and 3653

# AWS VPC SUBNETS SHOULD NOT ALLOW AUTOMATIC PUBLIC IP ASSIGNMENT:
aws ec2 modify-subnet-attribute --subnet-id ${resourceId} --region ${region}  --no-map-public-ip-on-launch
aws ec2 modify-subnet-attribute --subnet-id ${cwagent-prometheus-replica-service} --region ${eu-west-1}  --map-public-ip-on-launch

# DESCRIBE LOGS:
aws logs describe-log-groups --log-group-name-prefix my-logs

# FIND LOGS WITHOUT RETENTION:
aws logs describe-log-groups | jq '.logGroups[] | select (has("retentionInDays") | not).logGroupName' > loggroups-without-retention.txt

# MODIFY THE INSTANCE METADATA PARAMETERS ON A RUNNING OR STOPPED INSTANCE:
aws ec2 modify-instance-metadata-options \
    --instance-id i-01641b18bb20a39a2 \
    --http-tokens required \
    --http-endpoint enabled

# DISABLE INSTANCE METADATA V2:
aws ec2 modify-instance-metadata-options \
    --instance-id i-003c379618cf5b598 \
    --http-tokens optional \
    --http-endpoint enabled

aws ec2 modify-instance-metadata-options \
    --instance-id  i-04c447b83cba6bd91 \
    --http-put-response-hop-limit 1 \
    --http-endpoint enabled

CHECK IF INSTANCE HAS IMDSV2:
If applied on a running instance, state changes from "pending" to "applied".
aws ec2 describe-instances --instance-id i-04c447b83cba6bd91

# REMOVE METADATA:
aws ec2 modify-instance-metadata-options \
    --instance-id i-003c379618cf5b598 \
    --http-endpoint disabled

# SET-ALARM-STATE
# https://awscli.amazonaws.com/v2/documentation/api/latest/reference/cloudwatch/set-alarm-state.html

# TO TEMPORARILY CHANGE THE STATE OF AN ALARM:
# Metric alarms returns to their actual state often within seconds. The metric alarm state change happens quickly, it is only visible in the alarm’s History tab in the CloudWatch console or through DescribeAlarmHistory.

# EXAMPLE SET THE SET-ALARM-STATE TO: "TESTING PURPOSES":
aws cloudwatch set-alarm-state --alarm-name "myalarm" --state-value ALARM --state-reason "testing purposes"

# ENABLE SERVER-SIDE ENCRYPTION (SSE) FOR (SNS) TOPICS:
aws sns set-topic-attributes \
    --topic-arn arn:aws:sns:eu-west-1:978605098368:cloudwatch-alarm-to-slack-notifications \
    --attribute-name KmsMasterKeyId \
    --attribute-value arn:aws:sns:eu-west-1:978605098368:alias/aws/sns

aws sns get-topic-attributes \
    --topic-arn "arn:aws:sns:eu-west-1:978605098368:subscription-service-subscription-prod"

aws sns list-topics
	--region eu-west-1 \
	--output table \
	--query 'Topics[]'


aws sns get-topic-attributes
	--region eu-west-1
	--topic-arn arn:aws:sns:eu-west-1:978605098368:aria-events-non-prod
	--query 'Attributes.KmsMasterKeyId'

# LIST THE URLS OF ALL SQS QUEUES AVAILABLE IN THE SELECTED AWS REGION
aws sqs list-queues \
	--region eu-west-1 > queues-urls.txt

aws sqs get-queue-attributes \
	--region eu-west-1 \
	--queue-url https://sqs.eu-west-1.amazonaws.com/978605098368/csa-data-subscription-event-firehose-dlq-prod \
	--attribute-names KmsMasterKeyId

{
  "KmsMasterKeyId": "alias/aws/sqs",
  "KmsDataKeyReusePeriodSeconds": "300"
}

aws managed key
{
  "KmsMasterKeyId": "alias/aws/sqs",
  "KmsDataKeyReusePeriodSeconds": "300"
}

custom kms key
{
  "KmsMasterKeyId": "<kms_cmk_custom_key_arn>",
  "KmsDataKeyReusePeriodSeconds": "300"
}

aws sqs --profile default set-queue-attributes \
	--region eu-west-1 \
	--queue-url https://sqs.eu-west-1.amazonaws.com/978605098368/transactional-email-feedback-as-dead-letter-queue-non-prod \
	--attributes file://enable-sqs-sse.json

aws ec2 create-key-pair \
    --key-name my-ec2-key-pair \
    --key-type rsa \
    --query "KeyMaterial" \
    --output text > my-ec2-key.pem

CHECK LOGS:
logs for api-gateway
{ "requestId":"$context.requestId", "ip": "$context.identity.sourceIp", "caller":"$context.identity.caller", "user":"$context.identity.user","requestTime":"$context.requestTime", "httpMethod":"$context.httpMethod","resourcePath":"$context.resourcePath", "status":"$context.status","protocol":"$context.protocol", "responseLength":"$context.responseLength"}

aws logs tail "/aws/lambda/prod-oplage-finance-archive" --follow

# LIST ALL FUNCTIONS:
aws lambda list-functions --query 'Functions[*].[FunctionName]' --output text > functions.txt
