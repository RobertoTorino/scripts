#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

LOG_GROUP="/aws/cognito/prod-distributieportaal"

#START_TIME=$(date -j -f "%Y-%m-%d %H:%M:%S" "${TODAY} 09:00:00" +%s)
#END_TIME=$(date -u +%s)

START_DAY=$(date -u -v-2d +%Y-%m-%d)
TODAY=$(date -u +%Y-%m-%d)

START_DAY_NAME=$(date -u -j -f "%Y-%m-%d" "$START_DAY" "+%A")
TODAY_NAME=$(date -u -j -f "%Y-%m-%d" "$TODAY" "+%A")

# Start time: yesterday at 00:00:00 UTC
START_TIME=$(date -j -u -f "%Y-%m-%d %H:%M:%S" "${START_DAY} 00:00:00" +%s)
# End time: today at 00:00:00 UTC (which is the end of yesterday)
END_TIME=$(date -j -u -f "%Y-%m-%d %H:%M:%S" "${TODAY} 00:00:00" +%s)

echo "=========================================="
echo "  AWS COGNITO AUTHENTICATION REPORT"
echo "=========================================="

# Query 1: Challenge sequences
echo "Fetching authentication challenge data..."
QUERY1='
fields @timestamp, @message
| filter @message like /USER_AUTH_EVENTS/
| filter @message like /challenges/
| parse @message /"challenges":\s*\[(?<challenges>[^\]]+)\]/
| stats count() as eventCount by challenges
'

QUERY_ID1=$(aws logs start-query \
    --log-group-name "$LOG_GROUP" \
    --start-time "$START_TIME" \
    --end-time "$END_TIME" \
    --query-string "$QUERY1" \
    --output text \
    --query 'queryId')

STATUS="Running"
while [ "$STATUS" = "Running" ] || [ "$STATUS" = "Scheduled" ]; do
    sleep 2
    STATUS=$(aws logs get-query-results --query-id "$QUERY_ID1" --output text --query 'status')
    printf "."
done
printf "\n"

RESULTS1=$(aws logs get-query-results --query-id "$QUERY_ID1" --output json)

# Calculate challenge totals
PASSWORD_SUCCESS=$(echo "$RESULTS1" | jq '[.results[] | select((.[0].field == "challenges" and (.[0].value | contains("Password:Success"))) or (.[1].field == "challenges" and (.[1].value | contains("Password:Success")))) | if .[0].field == "eventCount" then (.[0].value | tonumber) else (.[1].value | tonumber) end] | add // 0')

PASSWORD_FAILURE=$(echo "$RESULTS1" | jq '[.results[] | select((.[0].field == "challenges" and (.[0].value | contains("Password:Failure"))) or (.[1].field == "challenges" and (.[1].value | contains("Password:Failure")))) | if .[0].field == "eventCount" then (.[0].value | tonumber) else (.[1].value | tonumber) end] | add // 0')

MFA_SUCCESS=$(echo "$RESULTS1" | jq '[.results[] | select((.[0].field == "challenges" and (.[0].value | contains("Mfa:Success"))) or (.[1].field == "challenges" and (.[1].value | contains("Mfa:Success")))) | if .[0].field == "eventCount" then (.[0].value | tonumber) else (.[1].value | tonumber) end] | add // 0')

MFA_FAILURE=$(echo "$RESULTS1" | jq '[.results[] | select((.[0].field == "challenges" and (.[0].value | contains("Mfa:Failure"))) or (.[1].field == "challenges" and (.[1].value | contains("Mfa:Failure")))) | if .[0].field == "eventCount" then (.[0].value | tonumber) else (.[1].value | tonumber) end] | add // 0')

TOTAL_EVENTS=$(echo "$RESULTS1" | jq '[.results[] | if .[0].field == "eventCount" then (.[0].value | tonumber) else (.[1].value | tonumber) end] | add // 0')

# Query 2: Overall statistics
echo "Fetching user statistics..."
QUERY2='
fields @timestamp
| filter eventSource = "USER_AUTH_EVENTS"
| stats
    count() as totalEvents,
    count_distinct(message.userSub) as uniqueUsers
'

QUERY_ID2=$(aws logs start-query \
    --log-group-name "$LOG_GROUP" \
    --start-time "$START_TIME" \
    --end-time "$END_TIME" \
    --query-string "$QUERY2" \
    --output text \
    --query 'queryId')

sleep 5
RESULTS2=$(aws logs get-query-results --query-id "$QUERY_ID2" --output json)

TOTAL_EVENTS_2=$(echo "$RESULTS2" | jq -r '.results[0][] | select(.field == "totalEvents") | .value')
UNIQUE_USERS=$(echo "$RESULTS2" | jq -r '.results[0][] | select(.field == "uniqueUsers") | .value')

# Query 3: Successful logins
echo "Fetching successful login data..."
QUERY3='
fields @timestamp
| filter eventSource = "USER_AUTH_EVENTS"
| filter message.eventResponse = "Pass"
| stats
    count() as successfulLogins,
    count_distinct(message.userSub) as uniqueSuccessfulUsers
'

QUERY_ID3=$(aws logs start-query \
    --log-group-name "$LOG_GROUP" \
    --start-time "$START_TIME" \
    --end-time "$END_TIME" \
    --query-string "$QUERY3" \
    --output text \
    --query 'queryId')

sleep 5
RESULTS3=$(aws logs get-query-results --query-id "$QUERY_ID3" --output json)

SUCCESSFUL_LOGINS=$(echo "$RESULTS3" | jq -r '.results[0][] | select(.field == "successfulLogins") | .value')
UNIQUE_SUCCESSFUL_USERS=$(echo "$RESULTS3" | jq -r '.results[0][] | select(.field == "uniqueSuccessfulUsers") | .value')

# Query 4: Failed logins
echo "Fetching failed login data..."
QUERY4='
fields @timestamp
| filter eventSource = "USER_AUTH_EVENTS"
| filter message.eventResponse != "Pass"
| stats
    count() as failedAttempts,
    count_distinct(message.userSub) as uniqueUsersWithFailures
'

QUERY_ID4=$(aws logs start-query \
    --log-group-name "$LOG_GROUP" \
    --start-time "$START_TIME" \
    --end-time "$END_TIME" \
    --query-string "$QUERY4" \
    --output text \
    --query 'queryId')

sleep 5
RESULTS4=$(aws logs get-query-results --query-id "$QUERY_ID4" --output json)

FAILED_ATTEMPTS=$(echo "$RESULTS4" | jq -r '.results[0][] | select(.field == "failedAttempts") | .value')
UNIQUE_USERS_WITH_FAILURES=$(echo "$RESULTS4" | jq -r '.results[0][] | select(.field == "uniqueUsersWithFailures") | .value')

# Calculate metrics
AVG_ATTEMPTS=$(echo "scale=1; $TOTAL_EVENTS_2 / $UNIQUE_USERS" | bc)
AVG_SUCCESSFUL=$(echo "scale=1; $SUCCESSFUL_LOGINS / $UNIQUE_SUCCESSFUL_USERS" | bc)
SUCCESS_RATE=$(echo "scale=1; $SUCCESSFUL_LOGINS * 100 / $TOTAL_EVENTS_2" | bc)
USER_SUCCESS_RATE=$(echo "scale=1; $UNIQUE_SUCCESSFUL_USERS * 100 / $UNIQUE_USERS" | bc)
FAILED_RATE=$(echo "scale=1; $FAILED_ATTEMPTS * 100 / $TOTAL_EVENTS_2" | bc)

TOTAL_PASSWORD=$((PASSWORD_SUCCESS + PASSWORD_FAILURE))
PASSWORD_SUCCESS_RATE=$(echo "scale=1; $PASSWORD_SUCCESS * 100 / $TOTAL_PASSWORD" | bc)

TOTAL_MFA=$((MFA_SUCCESS + MFA_FAILURE))
MFA_SUCCESS_RATE=$(echo "scale=1; $MFA_SUCCESS * 100 / $TOTAL_MFA" | bc)

USERS_NEVER_SUCCEEDED=$((UNIQUE_USERS - UNIQUE_SUCCESSFUL_USERS))
USERS_NEVER_SUCCEEDED_PCT=$(echo "scale=1; $USERS_NEVER_SUCCEEDED * 100 / $UNIQUE_USERS" | bc)

# Print the summary report
echo ""
echo "=========================================="
echo "  AUTHENTICATION SUMMARY REPORT"
echo "=========================================="
echo " Start time: $START_DAY_NAME ${START_DAY} 00:00:00  ->  $START_TIME"
echo " End time:   $TODAY_NAME ${TODAY} 00:00:00  ->  $END_TIME"
echo "=========================================="
echo "  OVERALL STATISTICS"
echo "  • Total authentication events: $TOTAL_EVENTS_2"
echo "  • Unique users: $UNIQUE_USERS"
echo "  • Average attempts per user: $AVG_ATTEMPTS"
echo ""
echo "  SUCCESS METRICS"
echo "  • Successful logins: $SUCCESSFUL_LOGINS ($SUCCESS_RATE% of all events)"
echo "  • Unique successful users: $UNIQUE_SUCCESSFUL_USERS ($USER_SUCCESS_RATE% of all users)"
echo "  • Average successful logins per user: $AVG_SUCCESSFUL"
echo ""
echo "  CHALLENGE BREAKDOWN"
echo "  • Password:Success: $PASSWORD_SUCCESS"
echo "  • Password:Failure: $PASSWORD_FAILURE"
echo "  • Password success rate: $PASSWORD_SUCCESS_RATE%"
echo "  • MFA:Success: $MFA_SUCCESS"
echo "  • MFA:Failure: $MFA_FAILURE"
echo "  • MFA success rate: $MFA_SUCCESS_RATE%"
echo ""
echo "  KEY INSIGHTS"
echo "  • High retry rate: $FAILED_ATTEMPTS failed attempts ($FAILED_RATE% of events)"
echo "  • MFA is the main friction point:"
echo "    - Password success rate: $PASSWORD_SUCCESS_RATE%"
echo "    - MFA success rate: $MFA_SUCCESS_RATE%"
echo "  • Most users eventually succeed: $UNIQUE_SUCCESSFUL_USERS out of $UNIQUE_USERS users"
echo "  • Users with failures: $UNIQUE_USERS_WITH_FAILURES users had at least one failure"
echo ""
echo "  CONCLUSION"
echo "  • $USERS_NEVER_SUCCEEDED users ($USERS_NEVER_SUCCEEDED_PCT%) never successfully logged in - may need support"
echo "  • Consider improving MFA UX - users are failing MFA challenges frequently"
echo "  • Look into why some users need multiple MFA attempts"
echo ""
echo "=========================================="

