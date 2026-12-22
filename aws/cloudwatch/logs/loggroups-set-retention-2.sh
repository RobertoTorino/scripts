#!/usr/bin/env bash

AWS="aws --output json"
JQ="jq --raw-output"
for GROUP in $($AWS logs describe-log-groups | $JQ -r '.logGroups[] | select (has("retentionInDays") | not).logGroupName' > log.txt)""
do
echo "$GROUP"
$AWS  logs put-retention-policy --log-group-name $GROUP --retention-in-days 30
done
