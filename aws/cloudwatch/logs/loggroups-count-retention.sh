#!/bin/zsh
# check if there are loggroups without retention.

# your aws profile
PROFILE="dpg-oplage-cf-978605098368"

assume "$PROFILE"
# count the loggroups variant 1
aws logs describe-log-groups --region us-east-1 --region eu-west-1 | jq -r '.logGroups[] | select (has("retentionInDays") | not).logGroupName' > no-log-retention-count.txt
awk 'END{print NR}' no-log-retention-count.txt

# count the loggroups variant 2
#aws logs describe-log-groups | jq '.logGroups[] | select (has("retentionInDays") | not).logGroupName' > no-log-retention.txt
#awk 'BEGIN {;} ("/[/]/") { n++ }; END { print "FOUND", n+0, "LOGGROUPS WITHOUT RETENTION PERIOD!! "}' no-log-retention.txt
