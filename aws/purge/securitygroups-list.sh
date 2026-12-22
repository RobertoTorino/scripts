#!/bin/sh
# list securitygroups

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws ec2 describe-security-groups --query "SecurityGroups[].GroupId" --output text > security-groups.txt
