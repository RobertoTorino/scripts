#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

#aws sqs receive-message \
#  --queue-url https://sqs.eu-west-1.amazonaws.com/769369456184/PROD-SesEmailSendingEventQueue \
#  --max-number-of-messages 1 \
#  --visibility-timeout 30 \
#  --wait-time-seconds 0

#aws sqs receive-message \
#  --queue-url https://sqs.eu-west-1.amazonaws.com/769369456184/PROD-SesEmailSendingEventQueue \
#  --max-number-of-messages 1 \
#  --query "Messages[0].Body" \
#  --output text \
#| jq -r '.Message | fromjson | {eventType, sendTime: .mail.timestamp, deliveryTime: .delivery.timestamp}'


aws sqs get-queue-attributes \
  --queue-url https://sqs.eu-west-1.amazonaws.com/769369456184/PROD-SesEmailSendingEventQueue \
  --attribute-names ApproximateNumberOfMessages
