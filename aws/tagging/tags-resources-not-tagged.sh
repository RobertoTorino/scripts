#!/bin/sh
# count not tagged resources

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws resourcegroupstaggingapi get-resources --tags-per-page 500 | jq -c '[.[]|.[] | select(.Tags|all(.Key!="application" or .Key!="cnca" | not))] | (.[], length)'

