#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

# nonprod
USER_POOL_ID="eu-west-1_0h0t1OmCU"
#USER_POOL_ID="eu-west-1_e0UrIld2m"
# prod
OUTPUT_FILE="output/user_activities.json"

# List all users in the user pool
users=$(aws cognito-idp list-users --user-pool-id $USER_POOL_ID --query 'Users[*].Username' --output text)

# Initialize the output JSON file
echo "[]" > $OUTPUT_FILE

# Loop through each user and get their auth events
for username in $users; do
    echo "Fetching auth events for user: $username"
    auth_events=$(aws cognito-idp admin-list-user-auth-events --user-pool-id $USER_POOL_ID --username $username)

    # Append the result to the output file
    jq --argjson events "$auth_events" --arg user "$username" \
       '. += [{"Username": $user, "AuthEvents": $events}]' \
       $OUTPUT_FILE > tmp.$$.json && mv tmp.$$.json $OUTPUT_FILE
done

echo "User activities have been saved to $OUTPUT_FILE"

