#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_0h0t1OmCU"
OUTPUT_FILE="output/user_activities.json"

# List all users in the user pool
users=$(aws cognito-idp list-users --user-pool-id $USER_POOL_ID --query 'Users[*].Username' --output text)



