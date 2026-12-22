#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-ADMIN-314842100699"

if ! assume "$PROFILE"; then
    echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403.! Api error ForbiddenException: No access.
          !Check your profiles in .aws/config. You are not authorized or not logged in to this account!"
    exit 1
fi

# PROD_NAME="lvknlpersverkoperspipelineprodlvknlpersverkopersECSServiceTaskDef7BA6C631"
NON_PROD_NAME="non-prod-lvk-nl-persverkopers"

#echo "Describe task definition Prod"
#aws ecs describe-task-definition --output json --task-definition $PROD_NAME > prod_taskdef.json

echo "Describe task definition NonProd"
aws ecs describe-task-definition --task-definition $NON_PROD_NAME --output json > nonprod_taskdef.json

