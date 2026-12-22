#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE


END=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
START=$(date -u -v-24H +"%Y-%m-%dT%H:%M:%SZ")

aws cloudtrail lookup-events \
    --region eu-west-1 \
    --lookup-attributes AttributeKey=EventName,AttributeValue=InitiateAuth \
    --start-time "$START" \
    --end-time "$END" \
    --output json | jq -r '
        .Events[] |
        .CloudTrailEvent | fromjson |
        select(.errorCode != null) |
        [
            .eventTime,
            .sourceIPAddress,
            .userAgent,
            .errorCode,
            (.errorMessage // ""),
            (.additionalEventData.sub // "")
        ] | @csv
    ' > output/all_failures.csv
