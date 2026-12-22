#!/bin/sh
# delete rout53 hosted zones

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws route53 list-hosted-zones --query "HostedZones[*].{Id:Id,Name:Name,RecordSetCount:ResourceRecordSetCount}" --output table
aws route53 list-resource-record-sets --hosted-zone-id Z07695451JJFD335Z4Q4I --query "ResourceRecordSets[*].ResourceRecords" --output table

aws route53 change-resource-record-sets --hosted-zone-id hosted_zone_id --change-batch '{"Changes":[{"Action":"DELETE","ResourceRecordSet": '"resourcerecordset"' }]}' \
    --output text --query 'ChangeInfo.Id'
aws route53 delete-hosted-zone --id hosted_zone_id --output text --query 'ChangeInfo.Id'

