#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE


# Configuration for DistributionToolsLogin
APP_CLIENT_ID="ioj710lketfjg0mk5hmanaf6l"
APP_CLIENT_NAME="DistributionToolsLogin"
DAYS_BACK=7

# Output files
OUTPUT_FILE="cognito_scan_$(date +%Y%m%d_%H%M%S).txt"
RAW_FILE="raw_events_$(date +%Y%m%d_%H%M%S).json"

# Calculate timestamps for macOS
START_TIME=$(date -v-${DAYS_BACK}d '+%Y-%m-%dT%H:%M:%S')
END_TIME=$(date '+%Y-%m-%dT%H:%M:%S')

# Clear output files
> "$OUTPUT_FILE"
> "$RAW_FILE"

echo "==================================================="
echo "Scanning for ALL Cognito events containing client ID"
echo "==================================================="
echo "App Client: $APP_CLIENT_NAME"
echo "Client ID: $APP_CLIENT_ID"
echo "Period: $START_TIME to $END_TIME"
echo "==================================================="

# List of ALL possible Cognito event names to check
COGNITO_EVENTS=(
    "InitiateAuth"
    "RespondToAuthChallenge"
    "AdminInitiateAuth"
    "AdminRespondToAuthChallenge"
    "ConfirmSignUp"
    "ResendConfirmationCode"
    "ForgotPassword"
    "ConfirmForgotPassword"
    "ChangePassword"
    "SetUserPassword"
    "AdminCreateUser"
    "AdminSetUserPassword"
    "SignUp"
    "GlobalSignOut"
    "AdminUserGlobalSignOut"
    "GetUser"
    "UpdateUserAttributes"
    "VerifyUserAttribute"
    "AdminGetUser"
    "AdminUpdateUserAttributes"
    "ListUsers"
    "AdminListGroupsForUser"
    "CreateUserPool"
    "CreateUserPoolClient"
    "UpdateUserPoolClient"
)

echo "Checking ${#COGNITO_EVENTS[@]} different Cognito event types..."
echo ""

# Function to check each event type
check_event_type() {
    local event_name=$1
    local count=0

    printf "Checking %-30s ... " "$event_name"

    # Get events and save raw data
    EVENTS=$(aws cloudtrail lookup-events \
        --lookup-attributes AttributeKey=EventName,AttributeValue="$event_name" \
        --start-time "$START_TIME" \
        --end-time "$END_TIME" \
        --output json)

    # Check if our client ID appears in any events
    MATCHING=$(echo "$EVENTS" | jq --arg client_id "$APP_CLIENT_ID" '
        .Events[] |
        select(.CloudTrailEvent | contains($client_id))
    ')

    if [ -n "$MATCHING" ]; then
        count=$(echo "$MATCHING" | jq -s length)
        echo "Found $count events"

        # Save to raw file
        echo "$MATCHING" | jq --arg event_type "$event_name" '. + {scanned_event_type: $event_type}' >> "$RAW_FILE"

        # Show sample event structure
        echo ""
        echo "Sample $event_name event structure:"
        echo "$MATCHING" | jq -r 'select(. != null) | .CloudTrailEvent | fromjson | keys | join(", ")' | head -1
        echo ""

    else
        echo "No matches"
    fi

    return $count
}

total_found=0

# Check each event type
for event in "${COGNITO_EVENTS[@]}"; do
    check_event_type "$event"
    found=$?
    total_found=$((total_found + found))
done

echo ""
echo "==================================================="
echo "SUMMARY"
echo "==================================================="
echo "Total events found containing client ID: $total_found"

if [ $total_found -gt 0 ]; then
    echo ""
    echo "Analyzing found events..."

    # Analyze the raw events we found
    jq -r '
        select(.CloudTrailEvent != null) |
        .CloudTrailEvent | fromjson |
        [.eventTime, .eventName, .sourceIPAddress, (.requestParameters.clientId // "N/A")] |
        @tsv
    ' "$RAW_FILE" | sort > /tmp/found_events.txt

    echo "Found events breakdown:"
    echo "Time                     Event Name               IP Address       Client ID"
    echo "------------------------------------------------------------------------"
    cat /tmp/found_events.txt | column -t

    echo ""
    echo "Event types found:"
    awk '{print $2}' /tmp/found_events.txt | sort | uniq -c

    echo ""
    echo "Total authentication events: $(wc -l < /tmp/found_events.txt)"

    # Clean up
    rm -f /tmp/found_events.txt

else
    echo ""
    echo "No events found at all for client ID: $APP_CLIENT_ID"
    echo ""
    echo "Possible reasons:"
    echo "1. Client ID might be incorrect"
    echo "2. No activity in the specified time period"
    echo "3. Events might be in a different AWS region"
    echo "4. CloudTrail might not be enabled for Cognito"
    echo "5. Different event names might be used"
    echo ""
    echo "Suggestions:"
    echo "- Verify the client ID in AWS Cognito console"
    echo "- Check if you're in the correct AWS region"
    echo "- Try a longer time period (e.g., 30 days)"
    echo "- Verify CloudTrail is enabled and capturing Cognito events"
fi

echo ""
echo "Raw events saved to: $RAW_FILE"
echo "Scan results saved to: $OUTPUT_FILE"

# Save summary to output file
{
    echo "==================================================="
    echo "Cognito Event Scan Results"
    echo "==================================================="
    echo "App Client: $APP_CLIENT_NAME"
    echo "Client ID: $APP_CLIENT_ID"
    echo "Period: $START_TIME to $END_TIME"
    echo "Total events found: $total_found"
    echo "==================================================="

    if [ $total_found -gt 0 ]; then
        echo ""
        echo "Events found for the following event types:"
        jq -r '.scanned_event_type' "$RAW_FILE" | sort | uniq -c
    fi
} > "$OUTPUT_FILE"
