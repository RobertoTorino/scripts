#!/bin/sh
# list bucket sizes

ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

s3list=$(aws _s3 ls | awk '{print $3}')
for s3dir in $s3list; do
  echo "$s3dir"
  aws _s3 ls "s3://$s3dir" --recursive --human-readable --summarize | grep "Total Size"
done
