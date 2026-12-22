#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

# check if verified
aws cognito-idp admin-get-user \
    --user-pool-id eu-west-1_e0UrIld2m \
    --username 10300002

