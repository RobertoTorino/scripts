#!/bin/sh
# delete sFTP transfer family server

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws transfer describe-server --server-id s-0a09f3a6c23247d18;
aws transfer describe-server --server-id s-84b013413e9d4f08a;
aws transfer describe-server --server-id s-a46bfef4a13047119;
