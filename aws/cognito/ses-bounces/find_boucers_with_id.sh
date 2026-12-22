#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE


# Get the SNS topic ARN
TOPIC_ARN=$(aws sns list-topics --region eu-west-1 --output json | \
    jq -r '.Topics[] | select(.TopicArn | contains("PRODCognitoConfigurationSetEmailToSns")) | .TopicArn')

echo "SNS Topic: $TOPIC_ARN"

# List subscriptions to see where bounces are going
aws sns list-subscriptions-by-topic \
    --topic-arn "$TOPIC_ARN" \
    --region eu-west-1 \
    --output json | jq -r '.Subscriptions[] | [.Protocol, .Endpoint] | @csv'
