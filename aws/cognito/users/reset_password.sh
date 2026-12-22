#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

aws cognito-idp admin-set-user-password \
    --user-pool-id eu-west-1_0h0t1OmCU \
    --username 25958977 \
    --password '' \
    --permanent

aws cognito-idp admin-set-user-mfa-preference \
    --user-pool-id "eu-west-1_e0UrIld2m" \
    --username "25958977" \
    --sms-mfa-settings Enabled=false,PreferredMfa=false

aws cognito-idp admin-get-user \
    --user-pool-id "eu-west-1_e0UrIld2m" \
    --username "25958977"


aws cognito-idp admin-set-user-mfa-preference \
    --user-pool-id "eu-west-1_e0UrIld2m" \
    --username "25958977" \
    --sms-mfa-settings Enabled=false,PreferredMfa=false \
    --email-mfa-settings Enabled=true,PreferredMfa=true
