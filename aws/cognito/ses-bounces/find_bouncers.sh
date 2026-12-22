#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

# Get bounce metrics for last 24 hours
START_TIME=$(date -u -v-24H +"%Y-%m-%dT%H:%M:%SZ")
END_TIME=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

aws cloudwatch get-metric-statistics \
    --region eu-west-1 \
    --namespace AWS/SES \
    --metric-name Bounce \
    --start-time "$START_TIME" \
    --end-time "$END_TIME" \
    --period 3600 \
    --statistics Sum
