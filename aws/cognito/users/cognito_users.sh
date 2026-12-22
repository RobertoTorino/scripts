#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_e0UrIld2m"
USERS_DETAILS_OUTPUT="output/users.json"
#USERS_OUTPUT="output/users.json"
#OUTPUT_FILE="output/user_activities.json"

# List all user details in the user pool
aws cognito-idp list-users --user-pool-id $USER_POOL_ID > $USERS_DETAILS_OUTPUT

# List all users in the user pool
# aws cognito-idp list-users --user-pool-id $USER_POOL_ID --query 'Users[*].Username' --output json > $USERS_OUTPUT

# get the user auth events
# aws cognito-idp admin-list-user-auth-events --user-pool-id $USER_POOL_ID --username user_name_here > $OUTPUT_FILE


#aws cognito-idp initiate-auth \
#  --region eu-west-1 \
#  --client-id h8c3lsmj5b2pddvfbke2io14h \
#  --auth-flow USER_PASSWORD_AUTH \
#  --analytics-metadata AnalyticsEndpointId=d70b2ba36a8c4dc5a04a0451aEXAMPLE \
#  --auth-parameters USERNAME=philip.van.der.wolf@dpgmedia.nl,PASSWORD=Rotterdam_2000 \
#  --user-context-data EncodedData=mycontextdata --client-metadata MyTestKey=MyTestValue
#
#aws cognito-idp initiate-auth \
#  --region eu-west-1 \
#  --client-id h8c3lsmj5b2pddvfbke2io14h \
#  --auth-flow USER_PASSWORD_AUTH \
#  --analytics-metadata AnalyticsEndpointId=d70b2ba36a8c4dc5a04a0451aEXAMPLE \
#  --auth-parameters USERNAME=philip.van.der.wolf@dpgmedia.nl,PASSWORD=Rotterdam_2000 \
#  --user-context-data EncodedData=mycontextdata \
#  --client-metadata MyTestKey=MyTestValue

# Check what the userid attribute is actually called
