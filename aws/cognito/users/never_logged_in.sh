#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_e0UrIld2m"

set -euo pipefail
INPUT_FILE=${INPUT_FILE:-output/users.csv}
CONCURRENCY=${CONCURRENCY:-24}

# Count how many users in INPUT_FILE have zero auth events
cat "$INPUT_FILE" \
| xargs -P "$CONCURRENCY" -n 1 -I{} sh -c '
  aws cognito-idp admin-list-user-auth-events \
    --user-pool-id eu-west-1_e0UrIld2m \
    --username "{}" \
    --max-results 1 \
  | jq -r "((.AuthEvents // []) | length) == 0"
' \
| grep -c '^true$'

# 894
