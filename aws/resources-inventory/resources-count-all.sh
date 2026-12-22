#!/bin/sh
# for debug use: aws "command" --debug

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

printf "number of resources in eu-west-1: "; aws resourcegroupstaggingapi get-resources --region eu-west-1 --query 'ResourceTagMappingList[].ResourceARN' --output json | jq -r length;
printf "number of resources in eu-west-2: "; aws resourcegroupstaggingapi get-resources --region eu-west-2 --query 'ResourceTagMappingList[].ResourceARN' --output json | jq -r length;
printf "number of resources in eu-west-3: "; aws resourcegroupstaggingapi get-resources --region eu-west-3 --query 'ResourceTagMappingList[].ResourceARN' --output json | jq -r length;
printf "number of resources in us-east-1: "; aws resourcegroupstaggingapi get-resources --region us-east-1 --query 'ResourceTagMappingList[].ResourceARN' --output json | jq -r length;
