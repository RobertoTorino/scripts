#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_e0UrIld2m"

#!/usr/bin/env bash
set -euo pipefail

# Requirements: awscli, jq
: "${USER_POOL_ID:?Set USER_POOL_ID}"

# 1) Export users with phone numbers to TSV
aws cognito-idp list-users --user-pool-id "$USER_POOL_ID" \
| jq -r '
  .Users[]
  | select(.Attributes | any(.Name == "phone_number"))
  | [
      .Username,
      (.Attributes[] | select(.Name == "email") | .Value // ""),
      (.Attributes[] | select(.Name == "phone_number") | .Value // ""),
      .UserStatus
    ] | @tsv
' > users_with_phone.tsv

# 2) macOS-friendly cutoff (30 days ago)
CUTOFF_EPOCH=$(date -v-30d +%s)

# jq filter to normalize ISO8601 with offset and microseconds to UTC seconds
# Examples handled:
#  - 2025-12-10T19:01:21.381000+01:00  -> 2025-12-10T18:01:21Z
#  - 2025-12-10T19:01:21+01:00         -> 2025-12-10T18:01:21Z
#  - 2025-12-10T19:01:21Z              -> 2025-12-10T19:01:21Z
JQ_TO_EPOCH='
def to_epoch_utc($cutoff):
  # If ends with Z, just strip fractional seconds and parse
  if (. | test("Z$")) then
    (sub("\\.\\d+Z$"; "Z") | strptime("%Y-%m-%dT%H:%M:%SZ") | mktime)
  else
    # Match: YYYY-MM-DDTHH:MM:SS(.fraction)?[+|-]HH:MM
    capture("^(?<dt>\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2})(?:\\.\\d+)?(?<sign>[+-])(?<oh>\\d{2}):(?<om>\\d{2})$")
    | (
        # Compute offset seconds (HH*3600 + MM*60)
        ((.oh | tonumber) * 3600 + (.om | tonumber) * 60)
        * (if .sign == "+" then 1 else -1 end)
      ) as $offset
    | (
        # Build a UTC-like string by applying offset in seconds
        # Use jq time parsing in local time then adjust; we parse the dt as if it were UTC,
        # then subtract offset to get actual UTC epoch
        (.dt + "Z") | strptime("%Y-%m-%dT%H:%M:%SZ") | mktime
      ) as $epoch_assuming_utc
    | ($epoch_assuming_utc - $offset)
  end;

(.AuthEvents // []) as $evts
| if ($evts | length) == 0 then
    false
  else
    [$evts[]?.CreationDate]
    | map(to_epoch_utc($cutoff))
    | any(. >= $cutoff)
  end
'

has_recent_login() {
  local username="$1" next="" found="no"
  while : ; do
    RESP=$(aws cognito-idp admin-list-user-auth-events \
      --user-pool-id "$USER_POOL_ID" \
      --username "$username" \
      ${next:+--next-token "$next"} \
      --max-results 50)

    if echo "$RESP" | jq -r --argjson cutoff "$CUTOFF_EPOCH" "$JQ_TO_EPOCH" | grep -q '^true$'; then
      found="yes"
      break
    fi

    next=$(echo "$RESP" | jq -r '.NextToken // empty')
    [ -z "$next" ] && break
  done
  echo "$found"
}

# 3) Also compute "has_logged_in_ever" quickly (any events regardless of time)
has_logged_in_ever() {
  local username="$1"
  aws cognito-idp admin-list-user-auth-events \
    --user-pool-id "$USER_POOL_ID" \
    --username "$username" \
    --max-results 1 \
  | jq '(.AuthEvents // []) | length' | awk '{print ($1 > 0) ? "yes" : "no"}'
}

# 4) Build CSV: username,email,phone_number,UserStatus,has_logged_in_ever,logged_in_last_30d
mkdir -p output
printf 'username,email,phone_number,UserStatus,has_logged_in_ever,logged_in\n' > output/users_with_phone_login.csv

while IFS=$'\t' read -r USERNAME EMAIL PHONE STATUS; do
  EVER=$(has_logged_in_ever "$USERNAME")
  RECENT=$(has_recent_login "$USERNAME")
  printf '%s,%s,%s,%s,%s,%s\n' "$USERNAME" "$EMAIL" "$PHONE" "$STATUS" "$EVER" "$RECENT"
done < users_with_phone.tsv >> output/users_with_phone_login.csv

echo "Written: output/users_with_phone_login.csv"

#USER_POOL_ID="eu-west-1_e0UrIld2m"
#aws cognito-idp admin-list-user-auth-events --user-pool-id "$USER_POOL_ID" --username "10300646" --max-results 1 | jq '.AuthEvents[] | {CreationDate, raw: .CreationDate, type: (type)}'
