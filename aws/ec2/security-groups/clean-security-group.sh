#!/bin/bash -e

SECURITY_GROUP_ID="sg-0824ceeaac6c2804e"


function main {
	# fetch VPC ID for security group
	local vpcId=$(aws ec2 describe-security-groups \
		--group-ids "$SECURITY_GROUP_ID" \
		--output text \
		--query "SecurityGroups[0].VpcId")

	# fetch default security group for VPC
	local defaultSecurityGroupId=$(aws ec2 describe-security-groups \
		--filters "Name=group-name,Values=default" "Name=vpc-id,Values=$vpcId" \
		--output text \
		--query "SecurityGroups[0].GroupId")

	echo "vpcID [$vpcId]"
	echo "default security group [$defaultSecurityGroupId]"

	local eniIdList=$(aws ec2 describe-network-interfaces \
		--filters "Name=group-id,Values=$SECURITY_GROUP_ID" \
		--output text \
		--query "NetworkInterfaces[].[NetworkInterfaceId]")

	local IFS=$'\n'
	local eni
	for eni in $eniIdList; do
		echo "Assign default security group [$defaultSecurityGroupId] to ENI [$eni]"
		aws ec2 modify-network-interface-attribute \
			--groups "$defaultSecurityGroupId" \
			--network-interface-id "$eni"
	done

	echo "Delete security group [$SECURITY_GROUP_ID]"
	aws ec2 delete-security-group --group-id "$SECURITY_GROUP_ID"
}


main
