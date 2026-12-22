#!/bin/sh

# --debug for verbose logging

alias assume="source assume"
PROFILE="PARADISE-NONPROD-715510619576"
INSTANCE_ID="i-00a130bf970d62c5e"

if ! assume "$PROFILE"; then
    echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403.! Api error ForbiddenException: No access.
          !Check your profiles in .aws/config. You are not authorized or not logged in to this account!"
    exit 1
fi
# Get subnet id from ec2
# aws ec2 describe-instances --instance-ids $INSTANCE_ID --query 'Reservations[*].Instances[*].SubnetId'
# subnet-04b8a40ec05b1196d

# Get cidr block from subnet
# aws ec2 describe-subnets --subnet-ids subnet-04b8a40ec05b1196d --query 'Subnets[*].CidrBlock'
# 10.233.64.0/24

# aws ec2-instance-connect ssh --instance-id $INSTANCE_ID \
#  --connection-type eice \
#  --eice-options endpointId=eice-0511ee073ac3ac9c2 \
#  --os-user ubuntu

# aws ec2 describe-instances --instance-ids $INSTANCE_ID --output json > acc-node-properties.json
aws ec2 describe-instance-types --instance-types r5a.2xlarge > acc-node-instance-type.json
aws s3 ls s3://s3://cs-falcon-installers-repository-prod-034859948244-cf/sensors/latest/linux/ubuntu/ --recursive
