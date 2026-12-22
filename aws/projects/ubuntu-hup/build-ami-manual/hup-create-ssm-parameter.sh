#!/bin/sh
# use --debug for verbose logging.
# !the instance id can change after a new deployment.
# creates a parameter in the systems manager/parameter store

alias assume="source assume"
PROFILE="PARADISE-NONPROD-715510619576"
assume $PROFILE


aws ssm put-parameter \
  --name "/custom/ubuntu/ami-id" \
  --description "Custom Ubuntu AMI ID for Paradise" \
  --type "String" \
  --value "ami-05e5c67f9c2adeefb" \
  --tags "Key=Application,Value=Paradise" "Key=Stage,Value=PROD" "Key=Squad,Value=Distributie Squad"
