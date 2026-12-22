#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE


# See how many messages are in the queue
aws sqs get-queue-attributes \
    --queue-url "https://sqs.eu-west-1.amazonaws.com/769369456184/PROD-SesEmailSendingEventQueue" \
    --attribute-names ApproximateNumberOfMessages \
    --region eu-west-1 \
    --query 'Attributes.ApproximateNumberOfMessages'
