#!/bin/sh

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws cloudformation list-stacks --query 'StackSummaries[].StackName' --output table

aws cloudformation list-stacks --stack-status-filter CREATE_COMPLETE ROLLBACK_COMPLETE UPDATE_COMPLETE UPDATE_ROLLBACK_COMPLETE \
--query 'sort_by(StackSummaries, &StackName)[*].[StackName, StackStatus]' --output table

aws cloudformation list-stacks --stack-status-filter CREATE_COMPLETE UPDATE_COMPLETE \
--query 'sort_by(StackSummaries, &StackName)[*].[StackName, StackStatus]' --output table


#CREATE_COMPLETE
#CREATE_IN_PROGRESS
#CREATE_FAILED
#DELETE_COMPLETE
#DELETE_FAILED
#DELETE_IN_PROGRESS
#REVIEW_IN_PROGRESS
#ROLLBACK_COMPLETE
#ROLLBACK_FAILED
#ROLLBACK_IN_PROGRESS
#UPDATE_COMPLETE
#UPDATE_COMPLETE_CLEANUP_IN_PROGRESS
#UPDATE_FAILED
#UPDATE_IN_PROGRESS
#UPDATE_ROLLBACK_COMPLETE
#UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS
#UPDATE_ROLLBACK_FAILED
#UPDATE_ROLLBACK_IN_PROGRESS
#IMPORT_IN_PROGRESS
#IMPORT_COMPLETE
#IMPORT_ROLLBACK_IN_PROGRESS
#IMPORT_ROLLBACK_FAILED
#IMPORT_ROLLBACK_COMPLETE
