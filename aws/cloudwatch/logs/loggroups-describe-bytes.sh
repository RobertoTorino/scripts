#!/bin/sh
# list the loggroup sizes

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"


aws logs describe-log-groups --log-group-name-prefix[\*\] \
| jq -M -r '.logGroups[] | "{\"logGroupName\":\"\(.logGroupName)\",\"storedBytes\":\(.storedBytes)}"' |  jq -s -c 'sort_by(.storedBytes) | .[]'
