#!/bin/sh

set -e

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume "$PROFILE"

# nonprod
USER_POOL_ID="eu-west-1_0h0t1OmCU"
# prod
# USER_POOL_ID="eu-west-1_e0UrIld2m"
OUTPUT_FILE="output/user_activities.json"

# Accept username as input
if [ -z "$1" ]; then
    read -p "Enter Cognito username: " username
else
    username=$1
fi

echo "Checking if Advanced Security Mode is enabled..."

security_mode=$(aws cognito-idp describe-user-pool \
  --user-pool-id "$USER_POOL_ID" \
  --query 'UserPool.UserPoolAddOns.AdvancedSecurityMode' \
  --output text)

if [ "$security_mode" = "NONE" ] || [ "$security_mode" = "None" ]; then
  echo "Advanced Security Mode is NOT enabled for user pool: $USER_POOL_ID"
  echo "You must enable it via console or CLI:"
  echo "  aws cognito-idp update-user-pool --user-pool-id $USER_POOL_ID --user-pool-add-ons AdvancedSecurityMode=AUDIT"
  exit 1
fi

echo "Advanced Security Mode is enabled ($security_mode)"
echo "Fetching auth events for user: $username"

auth_events=$(aws cognito-idp admin-list-user-auth-events \
  --user-pool-id "$USER_POOL_ID" \
  --username "$username" 2>/dev/null || echo "{}")

# Ensure output directory exists
mkdir -p "$(dirname "$OUTPUT_FILE")"

# Write results to file (only if auth_events is valid JSON)
if echo "$auth_events" | jq empty 2>/dev/null; then
  echo "[]" > "$OUTPUT_FILE"
  jq --argjson events "$auth_events" --arg user "$username" \
     '. += [{"Username": $user, "AuthEvents": $events}]' \
     "$OUTPUT_FILE" > tmp.$$.json && mv tmp.$$.json "$OUTPUT_FILE"
  echo "User activity saved to $OUTPUT_FILE"
else
  echo "No valid auth events found for $username or an error occurred."
fi
