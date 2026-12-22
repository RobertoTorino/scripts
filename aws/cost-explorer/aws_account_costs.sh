#!/bin/sh

MONTH_FIRST_DAY=$( date -v1d -v-1m +%Y-%m-%d )
MONTH_LAST_DAY=$( date -v1d -v-1d -v+1m -v-1m +%Y-%m-%d )

echo "Cost Period:" "$MONTH_FIRST_DAY"  "-" "$MONTH_LAST_DAY";
echo "AWS Alias:" "$(aws iam list-account-aliases --query AccountAliases --output text)"
