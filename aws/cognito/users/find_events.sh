#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

# create cli-skeleton
#aws cloudtrail lookup-events --generate-cli-skeleton > LookupEvents.txt

#aws cloudtrail lookup-events \
#--cli-input-json file://LookupEvents.txt --max-items 120000 --output text > output/cognito.csv

END=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
START=$(date -u -v-24H +"%Y-%m-%dT%H:%M:%SZ")

aws cloudtrail lookup-events \
    --region eu-west-1 \
    --lookup-attributes AttributeKey=EventName,AttributeValue=InitiateAuth \
    --start-time "$START" \
    --end-time "$END" \
    --output json > raw_events.json

# Check what you got
cat raw_events.json | jq '.'
