#!/bin/zsh
# count not tagged resources

#aws resourcegroupstaggingapi get-resources --tags-per-page 500 | jq -c '[.[]|.[] | select(.Tags|all(.Key!="application" or .Key!="cnca" | not))] | (.[], length)'
aws resourcegroupstaggingapi get-resources --tags-per-page 500 | jq -c '[.[]|.[] | select(.Tags|all(.Key!="Stage" | not))] | (.[], length)'
