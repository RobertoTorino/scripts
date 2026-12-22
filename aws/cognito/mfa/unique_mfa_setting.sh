#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_e0UrIld2m"

set -euo pipefail
: "${USER_POOL_ID:?Set USER_POOL_ID}"
CONCURRENCY=${CONCURRENCY:-24}

# Stream all usernames via list-users pagination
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

# Worker: prints CSV row only if MFA is present
worker() {
  local U="$1"
  RESP=$(aws cognito-idp admin-get-user --user-pool-id "$USER_POOL_ID" --username "$U") || exit 0

  # Build mfa_method string
  METHODS=$(echo "$RESP" | jq -r '
    {
      PreferredMfaSetting,
      UserMFASettingList,
      MFAOptions
    } as $u
    | (
        # Start with explicit list if present
        ($u.UserMFASettingList // [])
        # Also include preferred if set and not already in list
        + (if ($u.PreferredMfaSetting // "") != "" then [ $u.PreferredMfaSetting ] else [] end)
        # Include legacy MFAOptions hints
        + ( ($u.MFAOptions // []) | map(
              (if .DeliveryMedium == "SMS" then "SMS_MFA" else .DeliveryMedium end)
            )
          )
      )
    | map(tostring) | unique | join("|")
  ')

  # Decide if user has MFA: any of the sources produced a non-empty string
  if [ -z "$METHODS" ]; then
    exit 0
  fi

  CREATED=$(echo "$RESP" | jq -r '.UserCreateDate // ""')
  UPDATED=$(echo "$RESP" | jq -r '.UserLastModifiedDate // ""')
  printf '%s,%s,%s,%s\n' "$U" "$METHODS" "$CREATED" "$UPDATED"
}
export -f worker
export USER_POOL_ID

mkdir -p output
echo "username,mfa_method,created_time,last_updated_time" > output/users_with_mfa.csv

stream_usernames | parallel -j "$CONCURRENCY" --no-notice worker {} >> output/users_with_mfa.csv

echo "Written: output/users_with_mfa.csv"
