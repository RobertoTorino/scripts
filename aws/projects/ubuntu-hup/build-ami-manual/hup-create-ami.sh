#!/bin/sh
# use --debug for verbose logging.
# !the instance id can change after a new deployment.

alias assume="source assume"
PROFILE="PARADISE-NONPROD-715510619576"
assume $PROFILE

aws ec2 create-image \
    --instance-id i-00be5d119188cf053 \
    --name "Custom-Ubuntu-AMI-For-Paradise" \
    --description "Custom Ubuntu AMI with the AWS CLIv2 and the CloudWatch Agent" \
    --tag-specifications 'ResourceType=image,Tags=[{Key=Application,Value=Paradise},{Key=Stage,Value=PROD},{Key=Squad,Value=Distributie Squad}]'

