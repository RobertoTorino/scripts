#!/bin/sh

for stack in $(aws cloudformation list-stacks --stack-status-filter CREATE_COMPLETE UPDATE_COMPLETE \
   | jq -r '.StackSummaries[].StackName'); do aws cloudformation describe-stack-resources --stack-name "non-prod-csa-lvk-be-ec2-windows-stack" \
   | jq -r '.StackResources[] | select (.ResourceType=="AWS::EC2::Instance")|.PhysicalResourceId'; done;

aws cloudformation describe-stack-resources \
    --stack-name my-stack
