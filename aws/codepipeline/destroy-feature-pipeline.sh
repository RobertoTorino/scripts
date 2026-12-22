#!/bin/bash

CURRENT_BRANCH=$(git branch --show-current)
RED='\033[0;31m'
NC='\033[0m' # No Color
GREEN='\033[0;32m'

printf "${GREEN}THE CURRENT BRANCH IS: [ $CURRENT_BRANCH ]${NC}\n"

if [[ $CURRENT_BRANCH == "main" ]]; then
    printf "${RED}🚫YOU ARE ON THE MAIN BRANCH! DON'T DESTROY THE MAIN PIPELINE!${NC}\n"
else
    ACCOUNT_ID=$(aws sts get-caller-identity --query "Account" 2> /dev/null)
    if [[ $ACCOUNT_ID == '"000000000000"' ]]; then
        echo "Destroying branch pipeline for branch ${CURRENT_BRANCH}"
        PIPELINE_BRANCH=$(git branch --show-current) npx cdk destroy cdk-service-pipeline
    else
        printf "${RED}🚫Aborting pipeline destruction. Make sure you are logged in to the AWS account!${NC}\n"
    fi
fi
