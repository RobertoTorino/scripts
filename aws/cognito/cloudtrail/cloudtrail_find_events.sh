#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

# create cli-skeleton
# aws cloudtrail lookup-events --generate-cli-skeleton > LookupEvents.txt

#Cognito Identity Pool Events
#GetId
#GetOpenIdToken
#AssumeRoleWithWebIdentity
#UnlinkIdentity
#Cognito User Pool Events
#AdminCreateUser
#AdminDeleteUser
#AdminUpdateUserAttributes
#AdminEnableUser
#AdminDisableUser
#AdminInitiateAuth
#AdminRespondToAuthChallenge
#InitiateAuth
#RespondToAuthChallenge

#SignUp
#ConfirmSignUp
#ForgotPassword
#ConfirmForgotPassword
#ChangePassword
#UpdateUserAttributes
#VerifyUserAttribute

#User Pool Management (via API or Console)
#CreateUserPool
#DeleteUserPool
#CreateUserPoolClient
#UpdateUserPool
#UpdateUserPoolClient


#aws cloudtrail lookup-events \
#  --lookup-attributes AttributeKey=EventName,AttributeValue=SignUp \
#  --max-results 10

#aws cloudtrail lookup-events \
#    --lookup-attributes AttributeKey=EventName,AttributeValue=InitiateAuth \
#    --max-results 1 \
#    --output json > cloudtrail_initiateauth_sample.json
#
#    where user id = dc7813ff-c53a-4985-9af3-03895bc3eb02

#aws cloudtrail lookup-events \
#--cli-input-json file://LookupEvents.txt --max-items 120000 --output text > cognito_07-2024.csv

# Thursday last week would be 2025-11-13 (adjust dates as needed)
# First, get all InitiateAuth events from that day

#aws cloudtrail lookup-events \
#    --lookup-attributes AttributeKey=EventName,AttributeValue=InitiateAuth \
#    --start-time 2025-11-13T00:00:00Z \
#    --end-time 2025-11-13T23:59:59Z \
#    --output json > cloudtrail_thursday_events.json

# Then use jq to filter and count by user ID length
# Count events where user ID length equals 36 (same as dc7813ff-c53a-4985-9af3-03895bc3eb02)
# Get events and analyze in one go
aws cloudtrail lookup-events \
    --lookup-attributes AttributeKey=EventName,AttributeValue=InitiateAuth \
    --start-time 2025-11-13T00:00:00Z \
    --end-time 2025-11-13T23:59:59Z \
    --output json | jq '{
        total_events: (.Events | length),
        user_ids_length_36: [.Events[] |
            select(.CloudTrailEvent | fromjson | .additionalEventData.sub != null) |
            .CloudTrailEvent | fromjson | .additionalEventData.sub |
            select(length == 36)] | length,
        user_ids_length_less_than_36: [.Events[] |
            select(.CloudTrailEvent | fromjson | .additionalEventData.sub != null) |
            .CloudTrailEvent | fromjson | .additionalEventData.sub |
            select(length < 36)] | length
    }' > cloudtrail_thursday_event_analysis.json
