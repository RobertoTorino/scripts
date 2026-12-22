#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

aws ec2 describe-route-tables \
    --query "RouteTables[*].{ID:RouteTableId, Routes:Routes, Associations:Associations}" \
    --output json > route-tables.json

