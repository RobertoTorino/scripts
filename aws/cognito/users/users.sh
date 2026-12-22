#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

# prod
# USER_POOL_ID="eu-west-1_e0UrIld2m"
# non-prod
USER_POOL_ID="eu-west-1_0h0t1OmCU"

USERS_DETAILS_OUTPUT="output/users_detailed.json"
#USERS_OUTPUT="output/users.json"
#OUTPUT_FILE="output/user_activities.json"

# List all user details in the user pool
aws cognito-idp list-users --user-pool-id $USER_POOL_ID > $USERS_DETAILS_OUTPUT

# List all users in the user pool
# aws cognito-idp list-users --user-pool-id $USER_POOL_ID --query 'Users[*].Username' --output json > $USERS_OUTPUT

# get the user auth events
# aws cognito-idp admin-list-user-auth-events --user-pool-id $USER_POOL_ID --username user_name_here > $OUTPUT_FILE

