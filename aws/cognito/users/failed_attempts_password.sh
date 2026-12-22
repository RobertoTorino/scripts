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
        select(.responseElements.authenticationResult == null or .errorCode != null) |
        [
            (.additionalEventData.sub // "unknown"),
            .eventTime,
            .sourceIPAddress,
            .userAgent,
            (.errorCode // "Failed"),
            (.errorMessage // "Authentication failed")
        ] | @csv
    ' > output/password_failures.csv
