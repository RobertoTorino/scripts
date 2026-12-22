#!/bin/bash

SecurityGroups=$(aws ec2 describe-security-groups --query "SecurityGroups[].[GroupId, GroupName]" --output text)

while read -r line; do
  SecurityGroupId=$(echo "$line" | awk '{print $1;}')
  SecurityGroupName=$(echo "$line" | awk '{print $2;}')
  c=$(aws ec2 describe-network-interfaces --filters "Name=group-id,Values=$SecurityGroupId" --query "length(NetworkInterfaces)" --output text)
  echo "$SecurityGroupId:" "$SecurityGroupName" "used:" "$c" "time(s)"
done <<< "$SecurityGroups"
