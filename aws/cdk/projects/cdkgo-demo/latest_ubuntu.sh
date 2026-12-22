#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

for profile in $PROFILE; do
  if ! assume "$profile"; then
    echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403. ! Api error ForbiddenException: No access.
!Check your profiles in .aws/config. You are not authorized or not logged in to this account!"
    exit 1
  fi
done

aws ec2 describe-images --output json --region eu-west-1 \
--filters "Name=name,Values=ubuntu/images/hvm-ssd/ubuntu*" \
--query 'sort_by(Images, &CreationDate)[-1].{Name: Name, ImageId: ImageId, CreationDate: CreationDate, Owner:OwnerId}'
