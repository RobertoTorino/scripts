#!/bin/sh

# set -euo pipefail

for cmd in aws curl jq python3; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "Missing required command: $cmd"
    exit 1
  fi
done

echo "Fetching AWS caller identity"
AWS_ACCOUNT_ID="$(aws sts get-caller-identity --query Account --output text)"
echo "AWS_ACCOUNT_ID=$AWS_ACCOUNT_ID"
echo "ORG_SLUG=$ORG_SLUG"
echo "SERVICE_SLUG=$SERVICE_SLUG"

echo "Fetching OIDC token from AWS STS"
OIDC_TOKEN="$(aws sts get-web-identity-token --audience cloudsmith --signing-algorithm RS256 --query 'WebIdentityToken' --output text)"

if [[ -z "$OIDC_TOKEN" || "$OIDC_TOKEN" == "None" ]]; then
  echo "Failed to obtain OIDC token from AWS STS"
  exit 1
fi

echo "OIDC token obtained successfully"

echo "Decoded JWT payload:"
python3 - <<'PY' "$OIDC_TOKEN"
import base64
import json
import sys

token = sys.argv[1]
try:
    payload = token.split('.')[1]
    payload += '=' * (-len(payload) % 4)
    decoded = base64.urlsafe_b64decode(payload.encode())
    print(json.dumps(json.loads(decoded), indent=2, sort_keys=True))
except Exception as exc:
    print(f"Failed to decode token payload: {exc}")
    sys.exit(1)
PY

echo "Exchanging OIDC token for Cloudsmith access token"
CLOUDSMITH_RESPONSE="$(curl -s -X POST "https://api.cloudsmith.io/openid/${ORG_SLUG}/" -H "Content-Type: application/json" -d "{\"oidc_token\": \"${OIDC_TOKEN}\", \"service_slug\": \"${SERVICE_SLUG}\"}")"

echo "Cloudsmith response: $CLOUDSMITH_RESPONSE"

CLOUDSMITH_JWT="$(echo "$CLOUDSMITH_RESPONSE" | jq -r '.token // empty')"

if [[ -z "$CLOUDSMITH_JWT" ]]; then
  echo "Failed to obtain Cloudsmith access token"
  exit 1
fi

echo "Cloudsmith access token obtained successfully"

