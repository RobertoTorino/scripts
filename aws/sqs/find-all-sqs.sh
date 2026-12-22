#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

#aws sqs list-queues --output json | jq -r '.QueueUrls[ ]' > sqs.json
#aws sqs list-queues --output json > sqs.json
#aws sqs list-queues --queue-name-prefix "prod" --output json

#aws sqs list-queues --output json | jq -r '.QueueUrls[] | select(contains("prod"))' > sqs.json

# aws sqs list-queues --output json | jq -r '.QueueUrls[] | select(contains("prod"))' > sqs.json

for url in $(cat sqs.json); do
    arn=$(aws sqs get-queue-attributes --queue-url $url --attribute-names QueueArn --output text --query 'Attributes.QueueArn');
    name=$(basename $url);
    echo "$name, $arn";
done > queue_names_and_arns.csv


aws elbv2 describe-tags --resource-arns arn:aws:elasticloadbalancing:eu-west-1:314842100699:loadbalancer/app/prod-ECSSe-BYVAB65RVO7Z/1bacdb403eb7a502
