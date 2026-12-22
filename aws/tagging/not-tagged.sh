#!/bin/sh
# count not tagged resources

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws resourcegroupstaggingapi get-resources --tags-per-page 500 | jq -r '.[]|.[] | select(.Tags|all(.Key!="Application" or .Key!="CNCA")) |.ResourceARN | (.[], length)'
aws resourcegroupstaggingapi get-resources --tags-per-page 500 | jq -r '[.[]|.[] | select(.Tags|all(.Key!="application" or .Key!="cnca")) |.ResourceARN] | (.[], length)'
aws resourcegroupstaggingapi get-resources --tags-per-page 500 | jq -r '[.[]|.[] | select(.Tags|all(.Key!="application" or .Key!="cnca"))] | (.[], length)'
aws resourcegroupstaggingapi get-resources --tags-per-page 500 | jq -c '[.[]|.[] | select(.Tags|all(.Key!="application" or .Key!="cnca" | not))] | (.[], length)'
                                                                 jq -r "map(select(.installed[].poured_from_bottle | not) | .name) | unique | .[]"

aws resourcegroupstaggingapi get-resources --tags-per-page 500 | jq -c '[.[]|.[] | select(.Tags|all(.Key!="application" or .Key!="cnca" | not))] | (.[], length)'


#!/usr/bin/env bash
#select(.imageTags | index("latest") | not)
#aws resourcegroupstaggingapi tag-resources --resource-arn-list
#[f] | (.[], length)
