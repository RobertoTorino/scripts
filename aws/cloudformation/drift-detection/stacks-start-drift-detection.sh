#!/bin/sh
# trigger drift detection on each stack in the current region
# false positives
# tags added automatically by AWS being reported as drift
# known bug in aws that shows drift detection on certain tags (see the sdo page on confluence)

# what it does:
# starts with a shell for loop.
# loops over the output of the cloudformation list-stacks command.
# filter the stacks with --stack-status-filter.
# reduce the output to a single stack name using --query, which filters the data with JMESPath.
# --output text.
# the for loop splits the list-stacks output by whitespace and runs the loop body for each item set as the $stack variable.
# run aws cloudformation detect-stack-drift in the loop body.
# list the stack names and results.

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

for stack in $(aws cloudformation list-stacks \
--stack-status-filter CREATE_COMPLETE ROLLBACK_COMPLETE UPDATE_COMPLETE UPDATE_ROLLBACK_COMPLETE \
--query 'StackSummaries[].StackName' \
--output text); do aws cloudformation detect-stack-drift \
--stack-name "$stack"; \
done
