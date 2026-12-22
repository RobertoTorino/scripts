#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

# prod
USER_POOL_ID="eu-west-1_e0UrIld2m"
# non-prod
#USER_POOL_ID="eu-west-1_0h0t1OmCU"

USERS_DETAILS_OUTPUT="output/count_users_details.json"

aws cognito-idp list-users --user-pool-id $USER_POOL_ID | jq -r '
    .Users[] |
    select(
        .Attributes |
        any(.Name == "phone_number") | not
    ) |
    [
        .Username,
        (.Attributes[] | select(.Name == "email") | .Value),
        .UserStatus
    ] | @csv
' > output/users_without_phone.csv
