#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

## find email
#aws cognito-idp admin-get-user \
#    --user-pool-id eu-west-1_e0UrIld2m \
#    --username 10301776 \
#    --query 'UserAttributes[?Name==`email`]'

# check if verified
#aws cognito-idp admin-get-user \
#    --user-pool-id eu-west-1_e0UrIld2m \
#    --username remyzierikzee \
#    --query 'UserAttributes[?Name==`email_verified`]'

## Remove email bounces
#aws sesv2 delete-suppressed-destination \
#    --email-address "jgamutsaerts@home.nl" \
#    --region eu-west-1 && echo "email-address-here"

# See how many messages are in the queue
#aws sqs get-queue-attributes \
#    --queue-url "https://sqs.eu-west-1.amazonaws.com/769369456184/PROD-SesEmailSendingEventQueue" \
#    --attribute-names ApproximateNumberOfMessages \
#    --region eu-west-1 \
#    --query 'Attributes.ApproximateNumberOfMessages'



LOG_GROUP="/aws/cognito/prod-distributieportaal"
USER_POOL_ID="eu-west-1_e0UrIld2m"

echo "=== Finding Users with Frequent MFA Failures (Unmasked) ==="

# Query with unmask on @message, then parse
QUERY_ID=$(aws logs start-query \
    --log-group-name "$LOG_GROUP" \
    --start-time $(date -u -v-24H +%s) \
    --end-time $(date -u +%s) \
    --query-string '
fields @timestamp, unmask(@message) as rawMessage
| filter @message like /USER_AUTH_EVENTS/
| filter @message like /Mfa:Failure/
| parse rawMessage /"userName":"(?<username>[^"]+)"/
| stats count() as failures by username
| filter failures >= 5
| sort failures desc
' \
    --region eu-west-1 \
    --output text \
    --query 'queryId')

echo "Query ID: $QUERY_ID"
echo "Waiting for results..."
sleep 10

# Get results
RESULTS=$(aws logs get-query-results \
    --query-id "$QUERY_ID" \
    --region eu-west-1 \
    --output json)

# Check status
STATUS=$(echo "$RESULTS" | jq -r '.status')

if [ "$STATUS" != "Complete" ]; then
    echo "Query not complete yet, waiting..."
    sleep 5
    RESULTS=$(aws logs get-query-results \
        --query-id "$QUERY_ID" \
        --region eu-west-1 \
        --output json)
fi

# Parse and check each user
echo -e "\n=== Users with 5+ MFA Failures in Last 24h ==="
echo "Username | Failures | Email | Status"
echo "---------|----------|-------|-------"

echo "$RESULTS" | jq -r '.results[] |
    select(length > 0) |
    [.[0].value, .[1].value] | @tsv' | while IFS=$'\t' read -r username failures; do

    # Skip if username is empty or null
    if [ -z "$username" ] || [ "$username" = "null" ]; then
        continue
    fi

    # Get user email
    EMAIL=$(aws cognito-idp admin-get-user \
        --user-pool-id "$USER_POOL_ID" \
        --username "$username" \
        --region eu-west-1 \
        --query 'UserAttributes[?Name==`email`].Value | [0]' \
        --output text 2>/dev/null)

    if [ -z "$EMAIL" ] || [ "$EMAIL" = "None" ]; then
        EMAIL="NOT_FOUND"
    fi

    # Check if email is on suppression list
    if [ "$EMAIL" != "NOT_FOUND" ]; then
        aws sesv2 get-suppressed-destination \
            --email-address "$EMAIL" \
            --region eu-west-1 > /dev/null 2>&1

        if [ $? -eq 0 ]; then
            STATUS="🚨 SUPPRESSED"
        else
            STATUS="✅ Active"
        fi
    else
        STATUS="❓ No Email"
    fi

    echo "$username | $failures | $EMAIL | $STATUS"
done

echo -e "\n=== Summary ==="
echo "🚨 SUPPRESSED = User cannot receive emails (remove from suppression)"
echo "❓ No Email = User has no email address in Cognito (needs to be added)"
echo "✅ Active = User can receive emails (issue is likely UX/timing)"


