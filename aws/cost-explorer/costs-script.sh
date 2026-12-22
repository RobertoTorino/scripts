#!/bin/sh

aws ce --region "eu-west-1" get-cost-and-usage \
--time-period Start=2022-06-01,End=2022-07-01 \
--granularity MONTHLY --metrics USAGE_QUANTITY BLENDED_COST \
--group-by Type=DIMENSION,Key=SERVICE | jq '[ .ResultsByTime[].Groups[] | select(.Metrics.BlendedCost.Amount + "$" >'0') | { (.Keys[0]): .Metrics.BlendedCost } ] | sort_by(.Amount) | add'

#!/bin/sh

aws ce --region "eu-west-1" get-cost-and-usage \
--time-period Start=2022-06-01,End=2022-07-01 \
--granularity MONTHLY --metrics USAGE_QUANTITY BLENDED_COST \
--group-by Type=DIMENSION,Key=SERVICE | jq '[ .ResultsByTime[].Groups[] | select(.Metrics.BlendedCost.Amount + "$" >'0') | { (.Keys[0]): .Metrics.BlendedCost } ] | sort_by(.Amount) | add' > test.json
