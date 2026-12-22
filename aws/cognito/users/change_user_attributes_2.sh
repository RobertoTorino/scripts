#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_e0UrIld2m"
USERNAME="SanderProductieTest"

set -euo pipefail
: "${USER_POOL_ID:?Set USER_POOL_ID}"
: "${USERNAME:?Set USERNAME}"

# # Clear per-user MFA methods (MFAOptions)
# aws cognito-idp admin-set-user-settings \
#   --user-pool-id "$USER_POOL_ID" \
#   --username "$USERNAME" \
#   --mfa-options '[]'

 # Show after
 aws cognito-idp admin-get-user \
   --user-pool-id "$USER_POOL_ID" \
   --username "$USERNAME" \
 | jq '{PreferredMfaSetting, UserMFASettingList, MFAOptions}'
