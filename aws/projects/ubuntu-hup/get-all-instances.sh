#!/bin/sh
# !the instance id can change after a new deployment.

alias assume="source assume"
PROFILE="PARADISE-PROD-691915824634"
assume $PROFILE

aws ec2 describe-instances \
    --filters "Name=instance-state-name,Values=running" \
    --query 'Reservations[*].Instances[*].[InstanceId, PrivateIpAddress, Tags[?Key==`Name`].Value | [0]]' \
    --output table


aws codepipeline list-pipelines --query "pipelines[*].{Name:name}" --output table
