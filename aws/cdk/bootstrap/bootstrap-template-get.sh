#!/bin/sh
# get your bootstrap template

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

# get bootstrap template from aws
cdk bootstrap --show-template > ~/Ideaprojects/__app-scripts/_output.dir/bootstrap-template.yaml
