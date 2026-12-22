#!/bin/bash
# for debug use: aws "command" --debug

aws logs describe-log-groups | jq '.logGroups[] | select (has("retentionInDays") | not).logGroupName' > log.txt
awk 'BEGIN {;} ("/[/]/") { n++ }; END { print "WE FOUND ", n+0, "LOGGROUPS WITHOUT RETENTION PERIOD SET!! "}' log.txt

#aws logs describe-log-groups | jq --raw-OUTPUT.DIR '.logGroups[] | select (has("retentionInDays")).logGroupName' > logyes.txt
#aws logs describe-log-groups | jq '.logGroups[] | select (has("retentionInDays")).logGroupName' > logyes.txt
#aws logs describe-log-groups | jq '.logGroups[] | select (has("retentionInDays") | not).logGroupName' > lognot.txt
