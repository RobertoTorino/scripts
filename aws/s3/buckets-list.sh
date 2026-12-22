#!/bin/sh
#list buckets

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "$ID - $ALIAS"

aws s3api list-buckets --query "Buckets[].Name"

