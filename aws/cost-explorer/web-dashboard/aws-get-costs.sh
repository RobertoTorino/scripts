#!/usr/bin/env zsh

#echo "enter AWS profile"
#read -r profile
#aws sso login --profile "$profile"

#if  [ "$profile" '=' !null ] ; then

Account=$( aws sts get-caller-identity --query Account )

echo "AWS ACCOUNT ID =" "$Account";

MONTH_FIRST_DAY=$( date -v1d -v-1m +%Y-%m-%d )
MONTH_LAST_DAY=$( date -v1d -v-1d -v+1m -v-1m +%Y-%m-%d )

echo "Start day =" "$MONTH_FIRST_DAY";
echo "End day =" "$MONTH_LAST_DAY";

echo "Calculate total costs..."
aws ce get-cost-and-usage \
--time-period Start="$MONTH_FIRST_DAY",End="$MONTH_LAST_DAY" \
--granularity MONTHLY --metrics USAGE_QUANTITY BLENDED_COST \
--group-by Type=DIMENSION,Key=LINKED_ACCOUNT | jq '[ .ResultsByTime[].Groups[] | select(.Metrics.BlendedCost.Amount + "$" > 0) | { (.Keys[0]): .Metrics.BlendedCost } ] | sort_by(.Amount) | add' > x-outputTotal.json

echo "Calculate detailed costs..."
aws ce get-cost-and-usage \
--time-period Start="$MONTH_FIRST_DAY",End="$MONTH_LAST_DAY" \
--granularity MONTHLY --metrics USAGE_QUANTITY BLENDED_COST \
--group-by Type=DIMENSION,Key=SERVICE | jq '[ .ResultsByTime[].Groups[] | select(.Metrics.BlendedCost.Amount + "$" > 0) | { (.Keys[0]): .Metrics.BlendedCost } ] | sort_by(.Service) | add' > x-outputDetail.json

#else
#    echo "no profile available!"
#fi
