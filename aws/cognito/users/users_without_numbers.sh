#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE


USER_POOL_ID="eu-west-1_e0UrIld2m"
USERS_DETAILS_OUTPUT="output/users.json"
USERS_FILTERED_OUTPUT="output/users_non_numeric_username.json"

# Create output directory if it doesn't exist
mkdir -p output

echo "Fetching all users from User Pool..."
# List all user details in the user pool
aws cognito-idp list-users --user-pool-id $USER_POOL_ID > $USERS_DETAILS_OUTPUT

echo "Filtering users where Username is not a number..."
# Filter users where Username is NOT purely numeric
jq '[.Users[] |
    select(.Username | test("^[0-9]+$") | not)]' $USERS_DETAILS_OUTPUT > $USERS_FILTERED_OUTPUT

# Count results
TOTAL_USERS=$(jq '.Users | length' $USERS_DETAILS_OUTPUT)
FILTERED_USERS=$(jq 'length' $USERS_FILTERED_OUTPUT)

echo "========================================="
echo "Total users in pool: $TOTAL_USERS"
echo "Users with non-numeric Username: $FILTERED_USERS"
echo "Users with numeric Username: $((TOTAL_USERS - FILTERED_USERS))"
echo "========================================="
echo ""
echo "Detailed results saved to:"
echo "  All users: $USERS_DETAILS_OUTPUT"
echo "  Filtered users: $USERS_FILTERED_OUTPUT"

# Show a sample of the filtered users
echo ""
echo "Sample of users with non-numeric Username:"
jq '.[0:10] | .[] | {
    username: .Username,
    email: (.Attributes[] | select(.Name == "email") | .Value),
    sub: (.Attributes[] | select(.Name == "sub") | .Value)
}' $USERS_FILTERED_OUTPUT
