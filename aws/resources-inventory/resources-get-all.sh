#!/bin/sh
# for debug use: aws "command" --debug

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws resourcegroupstaggingapi get-resources --region eu-west-1 \
    --query 'ResourceTagMappingList[].{Resources_Region_EU_West_One:ResourceARN}' --output table;
aws resourcegroupstaggingapi get-resources --region eu-west-2 \
    --query 'ResourceTagMappingList[].{Resources_Region_EU_West_Two:ResourceARN}' --output table;
aws resourcegroupstaggingapi get-resources --region eu-west-3 \
    --query 'ResourceTagMappingList[].{Resources_Region_EU_West_Three:ResourceARN}' --output table;
aws resourcegroupstaggingapi get-resources --region us-east-1 \
    --query 'ResourceTagMappingList[].{Resources_Region_US_East_One:ResourceARN}' --output table;

# --no-paginate --no-cli-pager
