#!/bin/sh
#check if there are loggroups without retention

alias assume="source assume"

#PROFILE="DISTRIBUTIE-769369456184"
#PROFILE="LVK-PROD-ADMIN-314842100699"
PROFILE="paradise-non-prod"
#PROFILE="paradise-prod"

assume "$PROFILE"
#AWS="aws --output json"
#JQ="jq --raw-output"

#get the loggroups without retention
#for GROUP in $(aws --output json logs describe-log-groups --region us-east-1 --region eu-west-1 | jq -r '.logGroups[] | select (has("retentionInDays") | not).logGroupName')""
#do
#echo "$GROUP" > logs.json
#done


AWS="aws --output json"
JQ="jq --raw-output"

for GROUP in $($AWS logs describe-log-groups | $JQ -r '.logGroups[] | select (has("retentionInDays") | not).logGroupName')""
do
echo $GROUP
$AWS  logs put-retention-policy --log-group-name $GROUP --retention-in-days 30
done

