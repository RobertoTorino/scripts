#!/usr/bin/env bash

# describe network interfaces and get the securitygroupId

MY_SEC_GROUPS="$( aws ec2 describe-network-interfaces \
       | jq '[.NetworkInterfaces[].Groups[]|.]|map({ (.GroupId|tostring): true }) | add'; \
       aws ec2 describe-security-groups | jq '[.SecurityGroups[].GroupId]|map({ (.|tostring): false })|add'; )"
echo "MY_SEC_GROUPS=$MY_SEC_GROUPS"
echo "$MY_SEC_GROUPS" | jq -s '[.[1], .[0]]|add|to_entries|[group_by(.value)[]|{ (.[0].value|if . then "in-use" else "unused" end): [.[].key] }]|add'

#jq '.entries[] | select(.icon != null) | select(.icon | contains("BBC")).uuid' file
