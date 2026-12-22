#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_e0UrIld2m"

set -euo pipefail

: "${USER_POOL_ID:?Set USER_POOL_ID}"
CONCURRENCY=${CONCURRENCY:-48}   # Try 48; lower to 32/24 if throttled
export USER_POOL_ID

# 1) Stream all usernames across pages
stream_usernames() {
  local token=""
  while : ; do
    if [ -n "$token" ]; then
      RESP=$(aws cognito-idp list-users --user-pool-id "$USER_POOL_ID" --pagination-token "$token")
    else
      RESP=$(aws cognito-idp list-users --user-pool-id "$USER_POOL_ID")
    fi
    echo "$RESP" | jq -r '.Users[]?.Username'
    token=$(echo "$RESP" | jq -r '.PaginationToken // empty')
    [ -z "$token" ] && break
  done
}

# 2) Worker: for one username, emit CSV row if MFA exists
worker() {
  local U="$1"
  RESP=$(aws cognito-idp admin-get-user --user-pool-id "$USER_POOL_ID" --username "$U") || exit 0

  # Build MFA methods: list + preferred + hints from MFAOptions
  METHODS=$(echo "$RESP" | jq -r '
    {
      PreferredMfaSetting,
      UserMFASettingList,
      MFAOptions
    } as $u
    | (
        ($u.UserMFASettingList // [])
        + (if ($u.PreferredMfaSetting // "") != "" then [ $u.PreferredMfaSetting ] else [] end)
        + ( ($u.MFAOptions // []) | map(
              # Normalize common values
              (if .DeliveryMedium == "SMS" then "SMS_MFA"
               elif .DeliveryMedium == "EMAIL" then "EMAIL_OTP"
               else (.DeliveryMedium // "")
               end)
            )
          )
      )
    | map(select(. != "")) | unique | join("|")
  ')
  [ -z "$METHODS" ] && exit 0

  CREATED=$(echo "$RESP" | jq -r '.UserCreateDate // ""')
  UPDATED=$(echo "$RESP" | jq -r '.UserLastModifiedDate // ""')

  printf '%s,%s,%s,%s\n' "$U" "$METHODS" "$CREATED" "$UPDATED"
}
export -f worker

mkdir -p output
echo "username,mfa_method,created_time,last_updated_time" > output/users_with_mfa.csv

# 3) Run workers in parallel
stream_usernames | parallel -j "$CONCURRENCY" --no-notice worker {} >> output/users_with_mfa.csv

