#!/bin/sh
#tag your bootstrap template

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

cdk bootstrap aws://009919116310/us-east-1 \
            --tags cnca=csa-cdk-toolkit

# cdk bootstrap --trust-for-lookup='aws-account-id'
cdk bootstrap --key01=value01 \
              --key02=value02 \
              --key03=value03
