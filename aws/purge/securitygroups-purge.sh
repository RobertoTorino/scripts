#!/bin/sh
# delete securitygroups

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws ec2 delete-security-group --group-id sg-01879e855c07bb0e9
