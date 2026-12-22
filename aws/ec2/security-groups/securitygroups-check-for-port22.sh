#!/bin/sh
#note "check if cidr ranges have ingress access to port 22"

alias assume="source assume"
#PROFILE="LVK-PROD-314842100699"
#PROFILE="DISTRIBUTIE-769369456184"
#PROFILE="PARADISE-PROD-691915824634"
PROFILE="PARADISE-NONPROD-715510619576"

assume "$PROFILE"
ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
DATE=$( date +%Y-%m-%d-%H:%M:%S )

echo "| DATE/TIME: $DATE "
echo "| YOUR AWS ACCOUNT ID AND AWS ACCOUNT NAME:" "$ID" - "$ALIAS"

aws ec2 describe-security-groups | jq '[ .SecurityGroups[].IpPermissions[] as $a | { "ports": [($a.FromPort|tostring),($a.ToPort|tostring)]|unique, "cidr": $a.IpRanges[].CidrIp } ] | [group_by(.cidr)[] | { (.[0].cidr): [.[].ports|join("-")]|unique }] | add'
