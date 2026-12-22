#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE


#USER_POOL_ID="eu-west-1_e0UrIld2m"
#APP_CLIENT_ID="1sb91ob573tbjp6vr3fohitb81"
#APP_CLIENT_NAME="IkBezorgApp-Livewall"
#START_TIME="2025-11-13T00:00:00Z"
#END_TIME="2025-11-13T23:59:59Z"
#
## Define the role groups
#ROLE_GROUPS=("roleDistributer" "roleLogisticalCoordinator" "roleOrderManager" "roleRegionManager" "accountManager" "admin")
#
#echo "========================================="
#echo "Active Users Report for $APP_CLIENT_NAME"
#echo "Period: $START_TIME to $END_TIME"
#echo "========================================="
#echo ""
#
## Create output file with header
#OUTPUT_FILE="active_users_by_role_$(date +%Y%m%d_%H%M%S).txt"
#echo "Active Users Report for $APP_CLIENT_NAME" > $OUTPUT_FILE
#echo "Period: $START_TIME to $END_TIME" >> $OUTPUT_FILE
#echo "=========================================" >> $OUTPUT_FILE
#echo "" >> $OUTPUT_FILE
#
#for GROUP_NAME in "${ROLE_GROUPS[@]}"; do
#    echo "Processing group: $GROUP_NAME..."
#
#    # Get users in this group
#    USER_IDS=$(aws cognito-idp list-users-in-group \
#        --user-pool-id $USER_POOL_ID \
#        --group-name $GROUP_NAME \
#        --output json 2>/dev/null | jq -r '.Users[].Attributes[] |
#        select(.Name == "sub") | .Value' | jq -R -s 'split("\n") | map(select(length > 0))')
#
#    TOTAL_USERS=$(echo $USER_IDS | jq 'length')
#
#    if [ "$TOTAL_USERS" -eq 0 ]; then
#        echo "  - Total users in group: 0"
#        echo "  - Active users: 0"
#        echo "$GROUP_NAME: 0 active / 0 total" >> $OUTPUT_FILE
#        echo ""
#        continue
#    fi
#
#    # Query CloudTrail for these users
#    UNIQUE_COUNT=$(aws cloudtrail lookup-events \
#        --lookup-attributes AttributeKey=EventName,AttributeValue=InitiateAuth \
#        --start-time $START_TIME \
#        --end-time $END_TIME \
#        --output json | jq --argjson ids "$USER_IDS" --arg clientId "$APP_CLIENT_ID" \
#        '[.Events[] |
#            select(.CloudTrailEvent | fromjson |
#            .requestParameters.clientId == $clientId and
#            .additionalEventData.sub as $sub |
#            $ids | index($sub) != null) |
#            .CloudTrailEvent | fromjson | .additionalEventData.sub] |
#        unique | length')
#
#    echo "  - Total users in group: $TOTAL_USERS"
#    echo "  - Active users: $UNIQUE_COUNT"
#    echo "$GROUP_NAME: $UNIQUE_COUNT active / $TOTAL_USERS total" >> $OUTPUT_FILE
#    echo ""
#done
#
#echo "========================================="
#echo "Report saved to $OUTPUT_FILE"
#echo "========================================="
#cat $OUTPUT_FILE


#USER_POOL_ID="eu-west-1_e0UrIld2m"
#START_TIME="2025-11-13T00:00:00Z"
#END_TIME="2025-11-13T23:59:59Z"
#
## Define the role groups
#ROLE_GROUPS=("roleDistributer" "roleLogisticalCoordinator" "roleOrderManager" "roleRegionManager" "accountManager" "admin")
#
#echo "========================================="
#echo "Active Users Report (All Apps)"
#echo "Period: $START_TIME to $END_TIME"
#echo "========================================="
#echo ""
#
## Create output file with header
#OUTPUT_FILE="active_users_by_role_$(date +%Y%m%d_%H%M%S).txt"
#echo "Active Users Report (All Apps)" > $OUTPUT_FILE
#echo "Period: $START_TIME to $END_TIME" >> $OUTPUT_FILE
#echo "=========================================" >> $OUTPUT_FILE
#echo "" >> $OUTPUT_FILE
#
#for GROUP_NAME in "${ROLE_GROUPS[@]}"; do
#    echo "Processing group: $GROUP_NAME..."
#
#    # Get users in this group
#    USER_IDS=$(aws cognito-idp list-users-in-group \
#        --user-pool-id $USER_POOL_ID \
#        --group-name $GROUP_NAME \
#        --output json 2>/dev/null | jq -r '.Users[].Attributes[] |
#        select(.Name == "sub") | .Value' | jq -R -s 'split("\n") | map(select(length > 0))')
#
#    TOTAL_USERS=$(echo $USER_IDS | jq 'length')
#
#    if [ "$TOTAL_USERS" -eq 0 ]; then
#        echo "  - Total users in group: 0"
#        echo "  - Active users: 0"
#        echo "$GROUP_NAME: 0 active / 0 total" >> $OUTPUT_FILE
#        echo ""
#        continue
#    fi
#
#    # Query CloudTrail for these users (without app client filter)
#    UNIQUE_COUNT=$(aws cloudtrail lookup-events \
#        --lookup-attributes AttributeKey=EventName,AttributeValue=InitiateAuth \
#        --start-time $START_TIME \
#        --end-time $END_TIME \
#        --output json | jq --argjson ids "$USER_IDS" \
#        '[.Events[] |
#            select(.CloudTrailEvent | fromjson |
#            .additionalEventData.sub as $sub |
#            $ids | index($sub) != null) |
#            .CloudTrailEvent | fromjson | .additionalEventData.sub] |
#        unique | length')
#
#    echo "  - Total users in group: $TOTAL_USERS"
#    echo "  - Active users: $UNIQUE_COUNT"
#    echo "$GROUP_NAME: $UNIQUE_COUNT active / $TOTAL_USERS total" >> $OUTPUT_FILE
#    echo ""
#done
#
#echo "========================================="
#echo "Report saved to $OUTPUT_FILE"
#echo "========================================="
#cat $OUTPUT_FILE

USER_POOL_ID="eu-west-1_e0UrIld2m"
APP_CLIENT_ID="1sb91ob573tbjp6vr3fohitb81"
APP_CLIENT_NAME="IkBezorgApp-Livewall"
START_TIME="2025-11-12T00:00:00Z"
END_TIME="2025-11-14T23:59:59Z"

# Define the role groups (including the Persgroep group)
ROLE_GROUPS=("roleDistributer" "roleLogisticalCoordinator" "roleOrderManager" "roleRegionManager" "accountManager" "admin" "eu-west-1_e0UrIld2m_Persgroep")

echo "========================================="
echo "Active Users Report for $APP_CLIENT_NAME"
echo "Period: $START_TIME to $END_TIME"
echo "========================================="
echo ""

# Create output file with header
OUTPUT_FILE="active_users_by_role_${APP_CLIENT_NAME}_$(date +%Y%m%d_%H%M%S).txt"
echo "Active Users Report for $APP_CLIENT_NAME" > $OUTPUT_FILE
echo "Period: $START_TIME to $END_TIME" >> $OUTPUT_FILE
echo "=========================================" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

for GROUP_NAME in "${ROLE_GROUPS[@]}"; do
    echo "Processing group: $GROUP_NAME..."

    # Get users in this group
    USER_IDS=$(aws cognito-idp list-users-in-group \
        --user-pool-id $USER_POOL_ID \
        --group-name $GROUP_NAME \
        --output json 2>/dev/null | jq -r '.Users[].Attributes[] |
        select(.Name == "sub") | .Value' | jq -R -s 'split("\n") | map(select(length > 0))')

    TOTAL_USERS=$(echo $USER_IDS | jq 'length')

    if [ "$TOTAL_USERS" -eq 0 ]; then
        echo "  - Total users in group: 0"
        echo "  - Active users: 0"
        echo "$GROUP_NAME: 0 active / 0 total" >> $OUTPUT_FILE
        echo ""
        continue
    fi

    # Query CloudTrail for these users with app client filter
    UNIQUE_COUNT=$(aws cloudtrail lookup-events \
        --lookup-attributes AttributeKey=EventName,AttributeValue=InitiateAuth \
        --start-time $START_TIME \
        --end-time $END_TIME \
        --output json | jq --argjson ids "$USER_IDS" --arg clientId "$APP_CLIENT_ID" \
        '[.Events[] |
            select(.CloudTrailEvent | fromjson |
            .requestParameters.clientId == $clientId and
            .additionalEventData.sub as $sub |
            $ids | index($sub) != null) |
            .CloudTrailEvent | fromjson | .additionalEventData.sub] |
        unique | length')

    echo "  - Total users in group: $TOTAL_USERS"
    echo "  - Active users (via $APP_CLIENT_NAME): $UNIQUE_COUNT"
    echo "$GROUP_NAME: $UNIQUE_COUNT active / $TOTAL_USERS total" >> $OUTPUT_FILE
    echo ""
done

echo "========================================="
echo "Report saved to $OUTPUT_FILE"
echo "========================================="
cat $OUTPUT_FILE


