#!/bin/sh
# delete s3 objects
# You can NOT remove objects from a bucket that has versioning enabled.
# S3 adds a delete marker when you delete an object, which is what this command does.

OBJECTS=s3://paper-delivery-service-edition-delivery-prod

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws s3 rm $OBJECTS --recursive
