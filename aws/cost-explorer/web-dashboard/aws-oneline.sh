#!/bin/sh

Account=$( aws sts get-caller-identity --query Account --output text )
Alias=$( aws iam list-account-aliases --query AccountAliases --output text )

MONTH_FIRST_DAY=$( date -v1d -v-1m +%Y-%m-%d )
MONTH_LAST_DAY=$( date -v1d -v-1d -v+1m -v-1m +%Y-%m-%d )

echo "CALCULATE_TOTAL_COSTS..."
echo "YOUR AWS_ACCOUNT_ID =" "$Account";
echo "YOUR AWS_ALIAS =" "$Alias";
echo "COSTS_PERIOD =" "$MONTH_FIRST_DAY" "-" "$MONTH_LAST_DAY";
aws ce get-cost-and-usage \
--time-period Start="$MONTH_FIRST_DAY",End="$MONTH_LAST_DAY" \
--granularity MONTHLY --metrics USAGE_QUANTITY BLENDED_COST \
--group-by Type=DIMENSION,Key=LINKED_ACCOUNT | jq -c '[ .ResultsByTime[].Groups[] | select(.Metrics.BlendedCost.Amount + "$" > '0') | { (.Keys[0]): .Metrics.BlendedCost } ] | sort_by(.Amount) | add'
