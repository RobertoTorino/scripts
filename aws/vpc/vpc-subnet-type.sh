#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

#aws ec2 describe-subnets --filters "Name=vpc-id,Values=vpc-000b5c1158fb4c251" \
#--query "Subnets[*].{ID:SubnetId, AZ:AvailabilityZone, Type:Tags[?Key=='aws-cdk:subnet-type']|[0].Value}" \
#--output table


#aws ec2 describe-subnets --filters "Name=vpc-id,Values=vpc-05dcfe2c91d8be2e8" \
#--query "Subnets[*].{ID:SubnetId, AZ:AvailabilityZone, Type:Tags[?Key=='aws-cdk:subnet-type']|[0].Value}" \
#--output table
#

aws ec2 describe-route-tables \
    --query "RouteTables[*].{ID:RouteTableId, Routes:Routes, Associations:Associations}" \
    --output json > route-tables.json
