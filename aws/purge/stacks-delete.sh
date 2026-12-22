#!/bin/sh
# delete cloudformation stacks

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

#for stack in $(aws cloudformation list-stacks --query 'StackSummaries[].StackName' \
#--output text); do aws cloudformation wait delete-stack --stack-name "$stack"; \
#done

aws cloudformation delete-stack --stack-name fospos-test-master-copy
# aws cloudformation wait stack-delete-complete
# aws cloudformation list-stacks --query 'StackSummaries[].StackName' --output table

