#!/bin/sh

#alias assume="source assume"
#PROFILE="LVK-PROD-ADMIN-314842100699"
#
#if ! assume "$PROFILE"; then
#    echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403.! Api error ForbiddenException: No access.
#          !Check your profiles in .aws/config. You are not authorized or not logged in to this account!"
#    exit 1
#fi

STACK_NAME=non-prod-lvk-nl-persverkopers

# Forcefully stop the CloudFormation stack rollback:
aws cloudformation cancel-update-stack --stack-name $STACK_NAME
