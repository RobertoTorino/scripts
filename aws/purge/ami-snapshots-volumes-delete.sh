#!/bin/sh
# delete ec2 snapshots

ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws ec2 describe-images --owners 612872225103 \
  --query 'Images[*].{ImageLocation:ImageLocation,ImageId:ImageId,Platform:PlatformDetails,State:State,CreationDate:CreationDate,RootDevice:RootDeviceName}' \
  --output table

aws ec2 describe-images --owners 612872225103 \
  --query 'Images[*].BlockDeviceMappings[].Ebs.{SnapshotId:SnapshotId}' \
  --output table

# get the shap-shot id using describe-images:
# deregister the image and delete the snapshot:
aws ec2 deregister-image --image-id ami-04b9407c060637358
aws ec2 delete-snapshot --snapshot-id snap-0e768f7bae932c130

# delete ec2 volume:
aws ec2 describe-volumes --query "Volumes[*].{VolumeId:VolumeId}" --output table
aws ec2 delete-volume --volume-id vol-01cd0687adbb5eab1

# delete ec2 keypair:
aws ec2 describe-key-pairs --query "KeyPairs[*].{KeyName:KeyName,KeyPairId:KeyPairId,CreateTime:CreateTime}" --output table
aws ec2 delete-key-pair --key-name lvk-poc-oplageKey

# delete EIP, find EIP with no associations:
aws ec2 describe-addresses --query 'Addresses[?AssociationId==null]' --output table

# get detailed EIP information:
aws ec2 describe-addresses --query 'Addresses[*].{PublicIp:PublicIp,AllocationId:AllocationId,Domain:Domain,IPv4Pool:PublicIpv4Pool}' --output table
aws ec2 release-address --allocation-id eipalloc-0e0a0c4509120f766
