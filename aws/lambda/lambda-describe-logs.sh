#!/bin/sh

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws logs describe-log-groups --query logGroups[*].logGroupName
aws logs describe-log-streams --log-group-name "Prod-SubscriptionService-AlbEcsStack-EcsServiceLogGroupBDFD42F7-sDYwMNHFhJDk" `--query logStreams[*].logStreamName` > logstreams.txt

#    "Prod-SubscriptionService-AlbEcsStack-EcsServiceLogGroupBDFD42F7-sDYwMNHFhJDk",
#    "Prod-SubscriptionService-ApiGatewayStack-ApiGatewayApiGatewayAccessLogsLogGroupDFAAB5BD-SUj3iFSP0Nsm"

aws logs get-log-events --log-group-name "Prod-SubscriptionService-AlbEcsStack-EcsServiceLogGroupBDFD42F7-sDYwMNHFhJDk" \
   --log-stream-name 'prod-subscription-service/subscription-service/ff89f53a47b64c27ac47820a55b4c7e0'
