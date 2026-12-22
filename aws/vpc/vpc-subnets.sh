#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

# Get Subnets from VPC
aws ec2 describe-subnets --filters "Name=vpc-id,Values=vpc-000b5c1158fb4c251" --query "Subnets[*].[SubnetId,AvailabilityZone,MapPublicIpOnLaunch]" --output table
