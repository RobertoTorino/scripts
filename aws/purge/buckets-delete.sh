#!/bin/sh
# delete s3 buckets

BUCKET=s3://cdkpipelinewithcrossregioeplicationbucket55347b7bb3fbfb902eab

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws s3 rb $BUCKET --force

# permanently delete
