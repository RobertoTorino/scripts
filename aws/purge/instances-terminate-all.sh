#!/bin/sh
# terminate instances

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

for region in `aws ec2 describe-regions | jq -r .Regions[].RegionName`
do
  echo "Terminating region $region..."
  aws ec2 describe-instances --region $region | jq -r .Reservations[].Instances[].InstanceId | \
  xargs -L 1 -I {} aws ec2 modify-instance-attribute --region $region --no-disable-api-termination --instance-id {}
  aws ec2 describe-instances --region $region | jq -r .Reservations[].Instances[].InstanceId | \
  xargs -L 1 -I {} aws ec2 terminate-instances --region $region --instance-id {}
done


aws ec2 terminate-instances --instance-id i-03dc40d8424779647
