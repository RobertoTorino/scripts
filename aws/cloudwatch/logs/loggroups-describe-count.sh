#!/bin/sh
# count the loggroups

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws logs describe-log-groups | jq '.logGroups[] | select (has("retentionInDays") | []).logGroupName' > loggroups.txt
awk 'BEGIN {;} ("/[/]/") { n++ }; END { print "FOUND", n+0, "LOGGROUPS"}' loggroups.txt

