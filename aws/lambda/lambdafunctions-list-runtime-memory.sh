#!/usr/bin/env bash

ALIAS=$(aws iam list-account-aliases --query "AccountAliases" --output text)
CALLER_ID=$(aws sts get-caller-identity --query "Account" --output text)

echo 'AWS_ACCOUNT:' "$ALIAS" - "$CALLER_ID"

aws lambda list-functions | jq -r '.Functions[] | .FunctionName+" "+.Runtime+" "+(.MemorySize|tostring)'
