#!/bin/sh
# process to delete roles

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws iam list-roles
aws iam delete-role --role-name account-service-master-buildBootjarProjectRole8CEF-1MOE9ICG2MN0H

# get all role names
aws iam list-roles --query 'Roles[*].RoleName' --output table

count roles
aws iam list-roles --query 'Roles[*].RoleName' > roles.txt
awk 'BEGIN {;} // { n++ }; END { print n+0, "ROLES!"}' roles.txt

# role names
aws iam list-roles | jq -r '.Roles[].RoleName'

# arns
aws iam list-roles | jq -r '.Roles[].Arn'

# you need to detach all policies first!
aws iam get-role --role-name account-service-master-buildBootjarProjectRole8CEF-1MOE9ICG2MN0H
aws iam create-role --role-name account-service-master-buildBootjarProjectRole8CEF-1MOE9ICG2MN0H --asume-role-policy-document '<text>'
aws iam delete-role --role-name

