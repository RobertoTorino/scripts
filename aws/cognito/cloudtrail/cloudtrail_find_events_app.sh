#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

# A
APP_CLIENT_ID="1sb91ob573tbjp6vr3fohitb81"
APP_CLIENT_NAME="IkBezorgApp-Livewall"
DAYS_BACK=14
OUTPUT_FILE="bezorg_app_report_$(date +%Y%m%d_%H%M%S).txt"

# B
#APP_CLIENT_ID="ioj710lketfjg0mk5hmanaf6l"
#APP_CLIENT_NAME="DistributionToolsLogin"
#DAYS_BACK=7
#OUTPUT_FILE="distributie_tools_report_$(date +%Y%m%d_%H%M%S).txt"

# Calculate timestamps for macOS
START_TIME=$(date -v-${DAYS_BACK}d '+%Y-%m-%dT%H:%M:%S')
END_TIME=$(date '+%Y-%m-%dT%H:%M:%S')

# Function to both display and write to file
log() {
    echo "$1" | tee -a "$OUTPUT_FILE"
}

# Clear the output file and start fresh
> "$OUTPUT_FILE"

log "==================================================="
log "Cognito Login Report"
log "==================================================="
log "App Client: $APP_CLIENT_NAME"
log "Client ID: $APP_CLIENT_ID"
log "Period: $START_TIME to $END_TIME"
log "Generated: $(date)"
log "==================================================="

# Function to extract login events with rate limiting
extract_login_events() {
    local event_name=$1

    echo "Processing $event_name events..." | tee -a "$OUTPUT_FILE"

    # Add delay to respect rate limits
    sleep 1

    aws cloudtrail lookup-events \
        --lookup-attributes AttributeKey=EventName,AttributeValue="$event_name" \
        --start-time "$START_TIME" \
        --end-time "$END_TIME" \
        --output json | \
    jq -r --arg client_id "$APP_CLIENT_ID" '
        .Events[] |
        select(.CloudTrailEvent | contains($client_id)) |
        .CloudTrailEvent | fromjson |
        select(.requestParameters.clientId == $client_id) |
        select(.errorCode == null or .errorCode == "") |
        {
            eventTime: .eventTime,
            eventName: .eventName,
            sourceIP: .sourceIPAddress,
            userAgent: .userAgent,
            userId: (.additionalEventData.sub // "N/A"),
            authFlow: (.requestParameters.authFlow // "N/A"),
            success: (if .errorMessage then "FAILED" else "SUCCESS" end),
            region: .awsRegion
        } |
        [.eventTime, .eventName, .sourceIP, .userId, .authFlow, .success] |
        @tsv'
}

# Collect login events (focusing on the main authentication events)
echo "Collecting login events..." | tee -a "$OUTPUT_FILE"
{
    extract_login_events "InitiateAuth"
    sleep 1.5  # Rate limiting delay
    extract_login_events "RespondToAuthChallenge"
} | sort > /tmp/login_events.txt

# Display sample results
log ""
log "Login Events (sample):"
log "Time                     Event                    IP Address       User ID                           Auth Flow        Status"
log "----------------------------------------------------------------------------------------------------------------------------"
head -10 /tmp/login_events.txt | column -t | tee -a "$OUTPUT_FILE"

if [ $(wc -l < /tmp/login_events.txt) -gt 10 ]; then
    log "... (showing first 10 of $(wc -l < /tmp/login_events.txt) total events)"
fi

log ""
log "==================================================="
log "LOGIN STATISTICS"
log "==================================================="

# Check if we have any events
if [ ! -s /tmp/login_events.txt ]; then
    log "No login events found for the specified client ID and time range."
    rm -f /tmp/login_events.txt
    echo "Report saved to: $OUTPUT_FILE"
    exit 0
fi

# Total logins
TOTAL_LOGINS=$(wc -l < /tmp/login_events.txt | tr -d ' ')
log "Total number of logins: $TOTAL_LOGINS"

# Successful vs failed logins
SUCCESSFUL=$(grep -c "SUCCESS" /tmp/login_events.txt 2>/dev/null || echo "0")
FAILED=$(grep -c "FAILED" /tmp/login_events.txt 2>/dev/null || echo "0")
log "Successful logins: $SUCCESSFUL"
log "Failed logins: $FAILED"

# Success rate
if [ $TOTAL_LOGINS -gt 0 ]; then
    SUCCESS_RATE=$((SUCCESSFUL * 100 / TOTAL_LOGINS))
    log "Success rate: ${SUCCESS_RATE}%"
fi

# Login types breakdown
log ""
log "Login types breakdown:"
awk '{print $2}' /tmp/login_events.txt | sort | uniq -c | sort -nr | tee -a "$OUTPUT_FILE"

# Auth flow breakdown
log ""
log "Authentication flows used:"
awk '{print $5}' /tmp/login_events.txt | sort | uniq -c | sort -nr | tee -a "$OUTPUT_FILE"

# Unique users
UNIQUE_USERS=$(awk '{print $4}' /tmp/login_events.txt | grep -v "N/A" | sort | uniq | wc -l | tr -d ' ')
log ""
log "Unique users: $UNIQUE_USERS"

# Unique IP addresses
UNIQUE_IPS=$(awk '{print $3}' /tmp/login_events.txt | sort | uniq | wc -l | tr -d ' ')
log "Unique IP addresses: $UNIQUE_IPS"

# Top IP addresses
log ""
log "Top 10 IP addresses:"
awk '{print $3}' /tmp/login_events.txt | sort | uniq -c | sort -nr | head -10 | tee -a "$OUTPUT_FILE"

# Activity by hour
log ""
log "Login activity by hour:"
awk '{print substr($1,12,2)}' /tmp/login_events.txt | sort | uniq -c | sort -k2n | tee -a "$OUTPUT_FILE"

# Daily breakdown
log ""
log "Daily login summary:"
awk '{print substr($1,1,10)}' /tmp/login_events.txt | sort | uniq -c | tee -a "$OUTPUT_FILE"

# Peak usage analysis
log ""
log "Peak usage analysis:"
PEAK_DAY=$(awk '{print substr($1,1,10)}' /tmp/login_events.txt | sort | uniq -c | sort -nr | head -1)
PEAK_HOUR=$(awk '{print substr($1,12,2)}' /tmp/login_events.txt | sort | uniq -c | sort -nr | head -1)
log "Busiest day: $PEAK_DAY"
log "Busiest hour: $PEAK_HOUR"

# Average logins per day
if [ $DAYS_BACK -gt 0 ]; then
    AVG_DAILY=$((TOTAL_LOGINS / DAYS_BACK))
    log "Average logins per day: $AVG_DAILY"
fi

# Cleanup
rm -f /tmp/login_events.txt

log ""
log "==================================================="
log "Report completed: $(date)"

echo ""
echo "Report saved to: $OUTPUT_FILE"
echo ""
echo "Quick Summary:"
echo "- Total logins: $TOTAL_LOGINS"
echo "- Unique users: $UNIQUE_USERS"
echo "- Success rate: ${SUCCESS_RATE:-0}%"
echo "- Date range: $START_TIME to $END_TIME"

