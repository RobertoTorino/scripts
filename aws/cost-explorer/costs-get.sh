#!/bin/sh

cd output||return

aws ce get-cost-and-usage \
--time-period Start=2022-06-01,End=2022-06-30 \
--granularity MONTHLY \
--metrics USAGE_QUANTITY BLENDED_COST \
--group-by Type=DIMENSION,Key=SERVICE | jq -r '[ .ResultsByTime[].Groups[] | select(.Metrics.BlendedCost.Amount + "$" > '0') | { (.Keys[0]): .Metrics.BlendedCost } ] | sort_by(.Amount) | add'

echo -en "\007"

sleep 60
kill -9 $PPID
