#!/bin/sh
# process to delete policies

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws iam delete-policy --policy-arn arn:aws:iam::612872225103:policy/lvk-poc-s3-access-non-prod
# arn:aws:rds:eu-west-1:612872225103:og:non-prod-lvk-poc-rds-dppoptiongroup-1gzt9po7lvulh                                                                                            |
# arn:aws:rds:eu-west-1:612872225103:subgrp:rds-subnetgroup-non-prod-1-cf

aws iam list-policies --scope Local \
    --only-attached \
    --query "Policies[*].{PolicyName:PolicyName,Attached:AttachmentCount,ARN:Arn}" --output table

aws iam list-entities-for-policy --policy-arn arn:aws:iam::612872225103:policy/lvk-poc-s3-access-non-prod --output table
aws iam list-user-policies --user-name lvk-poc-s3-access

aws rds delete-option-group --option-group-name non-prod-lvk-poc-rds-dppoptiongroup-1gzt9po7lvulh
aws rds describe-option-groups

aws rds delete-db-snapshot --db-snapshot-identifier rds:cf-oracle-lvk-poc-2022-09-03-05-33
aws rds delete-db-instance-automated-backup --db-instance-automated-backups-arn "arn:aws:rds:eu-west-1:612872225103:db:cf-oracle-lvk-poc"

# difficult so used the console
