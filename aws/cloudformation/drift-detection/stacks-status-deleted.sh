#!/bin/sh
# list deleted stacks and count

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws cloudformation list-stacks --no-cli-pager --stack-status-filter DELETE_COMPLETE \
--query 'sort_by(StackSummaries, &StackName)[*].[StackName, StackStatus, StackId]' \
--output json | jq length

aws cloudformation list-stacks --no-cli-pager --stack-status-filter DELETE_COMPLETE \
--query 'sort_by(StackSummaries, &StackName)[*].[StackName, StackStatus, StackId]' \
--output txt > stacks-deleted.txt
