#!/bin/sh
# count all loggroups with and without retention

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws logs describe-log-groups | jq '.logGroups[] | select (has("retentionInDays") | []).logGroupName' > loggroups.txt
awk 'BEGIN {;} ("/[/]/") { n++ }; END { print "FOUND", n+0, "LOGGROUPS"}' loggroups.txt

aws logs describe-log-groups | jq '.logGroups[] | select (has("retentionInDays") | not).logGroupName' > retention-not.txt
awk 'BEGIN {;} ("/[/]/") { n++ }; END { print "FOUND", n+0, "LOGGROUPS WITHOUT RETENTION PERIOD!! "}' retention-not.txt

aws logs describe-log-groups | jq '.logGroups[] | select (has("retentionInDays")).logGroupName' > retention-yes.txt
awk 'BEGIN {;} ("/[/]/") { n++ }; END { print "FOUND", n+0, "LOGGROUPS WITH A RETENTION PERIOD!! "}' retention-yes.txt
