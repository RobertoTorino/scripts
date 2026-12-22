#!/bin/sh

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws ce get-cost-and-usage \
--time-period Start=2022-12-01,End=2022-12-12 \
--granularity MONTHLY \
--metrics USAGE_QUANTITY BLENDED_COST \
--group-by Type=DIMENSION,Key=SERVICE | jq -r '[ .ResultsByTime[].Groups[] | select(.Metrics.BlendedCost.Amount + "$" > '0') | { (.Keys[0]): .Metrics.BlendedCost } ] | sort_by(.Amount) | add'
echo -en "\007"

sleep 60
kill -9 $PPID
# options
# --granularity (string)
# sets the cost granularity to MONTHLY DAILY or HOURLY.
# if granularity isn’t set, the response object does not include the granularity.
# Possible values:
# DAILY
# MONTHLY
# HOURLY

# unblended costs
# unblended costs, this is the cost dataset presented to you on the bills page.
# it is the default option for analyzing costs using cost explorer or setting custom budgets.

# amortized costs
# amortized costs is useful in cases in which it does not make sense to view your costs on the day that they were charged.
# useful for those if you have purchased reservations.

# blended costs
# blended costs were created to support customers who chose to consolidate their billing under a single paying account.
# these costs are not used frequently due to the way that they are calculated.
# blended costs are calculated by multiplying each account’s service usage against a blended rate.
# a blended rate is the average rate of on-demand usage plus savings plans- and reservation-related usage
# that is consumed by member accounts in an organization for a particular service.
