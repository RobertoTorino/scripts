#!/usr/bin/env bash

aws ec2 describe-network-interfaces | jq '[.NetworkInterfaces[].Groups[]|.]|map({ (.GroupId|tostring): true }) | add';



# aws ec2 describe-security-groups |
# jq '[.SecurityGroups[].GroupId]|map({ (.|tostring): true })|add'; } |
# jq -s '[.[1], .[0]]|add|to_entries|[group_by(.value)[]|{ (.[0].value|if .
# then "in-use" else "unused" end): [.[].key] }]|add'

