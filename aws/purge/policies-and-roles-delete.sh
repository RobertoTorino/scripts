#!/bin/sh
# delete roles and policies

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

# aws iam list-roles --query 'Roles[].[RoleName]' --output text > roles.hcl
# aws iam delete-role --role-name test
# an error occurred (DeleteConflict) when calling the DeleteRole operation: Cannot delete entity, must delete policies first.
# delete the policies first that is connected with the role.
aws iam list-role-policies > role-policies.txt
# aws iam delete-role-policy --role-name lambda_start_stop_ec2 --policy-name
