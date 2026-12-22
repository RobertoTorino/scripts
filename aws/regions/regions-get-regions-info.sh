#!/bin/sh

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws lightsail get-regions \
    --query "regions[*].{A_Name:name,B_Code:continentCode,C_Location:displayName,D_Description:description}" --output table
