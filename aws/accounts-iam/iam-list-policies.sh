#!/bin/sh

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"


# to list policies you need 2 commands, as there are 2 types of policies: attached policies and inline policies

# attached policies
aws iam list-attached-role-policies --role-name account-service-master-buildBootjarProjectRole8CEF-1MOE9ICG2MN0H

# inline policies
aws iam list-role-policies --role-name account-service-master-buildBootjarProjectRole8CEF-1MOE9ICG2MN0H

# add/remove an inline policy
aws iam put-role-policy --role-name <role name> --policy-name <policy name> --policy-document '<text>'
aws iam delete-role-policy --role-name <role name> --policy-name <policy name>

# attach/detach an existing policy
aws iam attach-role-policy --role-name <role name> --policy-arn <policy arn>
aws iam detach-role-policy -q-role-name <role name> --policy-arn <policy arn>

# All - Local - AWS
aws iam list-policies --scope All --only-attached

aws iam list-policies --query 'Policies[*].PolicyName' --output table

aws iam delete-policy --policy-arn arn:aws:iam::123456789012:policy/MySamplePolicy
