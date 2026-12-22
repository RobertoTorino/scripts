#!/bin/sh
# count number of drifted stacks
# false positives:
# tags added automatically by AWS being reported as drift
# known bug in aws that shows drift detection on certain tags (see the sdo page on confluence)

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws cloudformation list-stacks --stack-status-filter CREATE_COMPLETE ROLLBACK_COMPLETE UPDATE_COMPLETE UPDATE_ROLLBACK_COMPLETE \
--query 'sort_by(StackSummaries, &StackName)[*].[StackName, StackStatus, DriftInformation.StackDriftStatus, DriftInformation.LastCheckTimestamp]' --output table > drifted-stacks.json
awk 'BEGIN {;} /DRIFTED/ { n++ }; END { print n+0, "DRIFTED STACKS!"}' drifted-stacks.json
