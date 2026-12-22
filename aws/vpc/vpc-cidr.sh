#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

# Get CIDR block from VPC
aws ec2 describe-vpcs --query "Vpcs[*].{ID:VpcId,Name:Tags[?Key=='Name']|[0].Value,CIDR:CidrBlock}" --output json > cidr-block.json

aws ec2 describe-subnets --filters "Name=vpc-id,Values=<your-vpc-id>" \
--query "Subnets[*].{ID:SubnetId, AZ:AvailabilityZone, Type:Tags[?Key=='aws-cdk:subnet-type']|[0].Value}" \
--output table

aws ec2 describe-subnets --filters "Name=vpc-id,Values=<YOUR_VPC_ID>" --query "Subnets[*].[SubnetId,AvailabilityZone,MapPublicIpOnLaunch]" --output table
