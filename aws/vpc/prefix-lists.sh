#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

#aws ec2 describe-managed-prefix-lists \
#    --query "PrefixLists[?PrefixListName=='com.amazonaws.eu-west-1.s3' || PrefixListName=='com.amazonaws.eu-west-1.ssm'].[PrefixListName, PrefixListId]" \
#    --region eu-west-1 \
#    --output json > prefix-lists.json

aws ec2 describe-managed-prefix-lists --query "PrefixLists[?PrefixListName=='com.amazonaws.eu-west-1.ssm'].[PrefixListName, PrefixListId]" --region eu-west-1 --output text


aws ec2 describe-route-tables --query "RouteTables[*].{ID:RouteTableId, Routes:Routes, Associations:Associations}" --output json

