#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_e0UrIld2m"
USERNAME="SanderProductieTest"

set -euo pipefail

: "${USER_POOL_ID:?Set USER_POOL_ID}"
: "${USERNAME:?Set USERNAME}"

aws cognito-idp admin-set-user-mfa-preference \
  --user-pool-id "$USER_POOL_ID" \
  --username "$USERNAME" \
  --sms-mfa-settings Enabled=false,PreferredMfa=false

