#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

# find email
#aws cognito-idp admin-get-user \
#    --user-pool-id eu-west-1_e0UrIld2m \
#    --username 19362235 \
#    --query 'UserAttributes[?Name==`email`]'


# or if username is unknown:
#aws cognito-idp list-users \
#    --user-pool-id eu-west-1_e0UrIld2m \
#    --filter "email = \"varsseveld@mecodistributie.nl\""

# or if username is unknown (partial email):
#aws cognito-idp list-users \
#    --user-pool-id eu-west-1_e0UrIld2m \
#    --filter "email ^= \"areazutphen@\""


# Finding log events for a specific user
USERNAME="19362235"
LOG_GROUP="/aws/cognito/prod-distributieportaal"

aws logs filter-log-events \
    --log-group-name "$LOG_GROUP" \
    --start-time $(date -u -v-24H +%s)000 \
    --filter-pattern "$USERNAME" \
    --region eu-west-1 \
    --output json | jq -r '.events[].message' > output.json
