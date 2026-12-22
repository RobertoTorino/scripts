#!/bin/sh

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

# aws ssm describe-instance-information --region eu-west-1 --instance-information-filter-list --query "InstanceInformationList"
# aws ssm describe-instance-information --query 'InstanceInformationList[*].[ComputerName,InstanceId,PlatformType,PlatformName,PlatformVersion]'
aws ssm describe-instance-information \
    --query 'InstanceInformationList[*].[ComputerName,PlatformName,PlatformVersion]' \
    --output table
