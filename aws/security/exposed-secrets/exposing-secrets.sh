#!/bin/sh
# find exposed secrets

alias assume="source assume"
#PROFILE="dpg-central-cf-288936206047"
#PROFILE="dpg-css-nonprod-cf-009919116310"
#PROFILE="dpg-css-build-cf-144590576402"
#PROFILE="dpg-css-prod-cf-037525244008"
#PROFILE="dpg-distributie-cf-769369456184"
#PROFILE="dpg-ide-nonprod-cf-251435566196"
#PROFILE="dpg-ide-build-cf-277447108860"
#PROFILE="dpg-ide-prod-cf-179998496726"
#PROFILE="dpg-lvk-nonprod-cf-801408737207"
#PROFILE="dpg-lvk-build-cf-035288788583"
#PROFILE="dpg-lvk-prod-cf-314842100699"
PROFILE="dpg-oplage-cf-978605098368"
#PROFILE="dpg-paradise-nonprod-cf-715510619576"
#PROFILE="dpg-paradise-prod-cf-691915824634"
#PROFILE="dpg-telephony-cf-284669853159"

assume "$PROFILE"
ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
DATE=$( date +%Y-%m-%d-%H:%M:%S )

echo "================================================================================="
echo "| DATE/TIME: $DATE - YOUR SESSION DURATION IS 12 HOURS "
echo "| YOUR AWS ACCOUNT ID AND AWS ACCOUNT NAME:" $ID - $ALIAS
echo "================================================================================="

aws lambda list-functions | jq -r '[.Functions[]|{name: .FunctionName, env: .Environment.Variables}]|.[]|select(.env|length > 0)' > 1-exposed.csv

sleep 60
kill -9 $PPID
