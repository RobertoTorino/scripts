#!/bin/sh
# tag resources

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws resourcegroupstaggingapi tag-resources \
--resource-arn-list arn:aws:s3:::MyProductionBucket \
--tags stage=prod,squad=cloud-it,cnca=awsconfig-rules

# OK output example:
# {
#     "FailedResourcesMap": {}
# }
