#!/bin/sh

# aws ssm send-command --document-name "AWS-UpdateSSMAgent" --document-version "1" --targets '[{"Key":"InstanceIds","Values":["i-01762e3545c3ae0b4"]}]' --parameters '{"version":["3.3.131.0"],"allowDowngrade":["false"]}' --timeout-seconds 600 --max-concurrency "50" --max-errors "0" --region eu-west-1

INSTANCE_ID=

aws ec2 start-instances --instance-ids ${INSTANCE_ID}
aws ec2 stop-instances --instance-ids ${INSTANCE_ID}
aws ec2 reboot-instances --instance-ids ${INSTANCE_ID}

