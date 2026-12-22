#!/bin/bash

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

OUTPUT_FILE="output/suppressed_emails_14days.csv"
mkdir -p output

# 1. Grab the total count of the entire list natively via JMESPath query
TOTAL_COUNT=$(aws sesv2 list-suppressed-destinations \
    --region eu-west-1 \
    --query 'length(SuppressedDestinationSummaries)' \
    --output text)

echo "Total emails currently on the suppression list: $TOTAL_COUNT"
echo "--------------------------------------------------------------"

# 2. Calculate the Unix timestamp
START_DATE=$(date -v-14d +%s)

# 3. Prepare the CSV header
echo "Email,Reason,LastUpdateTime" > $OUTPUT_FILE

# 4. Fetch ONLY the blocks from the last 30 days and process them
aws sesv2 list-suppressed-destinations \
    --region eu-west-1 \
    --start-date $START_DATE \
    --output json | jq -r '
        .SuppressedDestinationSummaries |
        sort_by(.LastUpdateTime) |
        reverse |
        .[] |
        [.EmailAddress, .Reason, .LastUpdateTime] | @csv
    ' >> $OUTPUT_FILE

echo ""

# 5. Strip quotes and format as a beautiful aligned table
cat $OUTPUT_FILE | sed 's/"//g' | column -s, -t
