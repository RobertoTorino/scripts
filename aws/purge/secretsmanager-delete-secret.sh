#!/bin/sh
# delete secretsmanager secrets

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

# aws secretsmanager list-secrets --query 'SecretList[*].{A_Name:Name,B_Description:Description,CreatedDate:CreatedDate,LastAccessedDate:LastAccessedDate}' --output table

aws secretsmanager delete-secret --secret-id poc/windows/backup --force-delete-without-recovery
