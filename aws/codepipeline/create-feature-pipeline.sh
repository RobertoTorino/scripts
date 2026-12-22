#!/bin/bash

CURRENT_BRANCH=$(git branch --show-current)
RED='\033[0;31m'
NC='\033[0m' # No Color
GREEN='\033[0;32m'

printf "${GREEN}THE CURRENT BRANCH IS: [ $CURRENT_BRANCH ]${NC}\n"

if [[ $CURRENT_BRANCH == "main" ]]; then
    printf "${RED}🚫YOU ARE ON THE MAIN BRANCH!!!${NC}\n"
    read -r -p $'\e[31m🚫ARE YOU SURE YOU WANT TO UPDATE THE PIPELINE STACK FOR THIS? (Y/N)\e[0m'
    echo " "
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        ACCOUNT_ID=$(aws sts get-caller-identity --query "Account" 2>/dev/null)
        if [[ $ACCOUNT_ID == '"000000000000"' ]]; then
            printf "${GREEN}deploying branch pipeline for branch ${CURRENT_BRANCH}${NC}"
            PIPELINE_BRANCH=$(git branch --show-current) npx cdk deploy cdk-service-pipeline
        else
            printf "${RED}Aborting pipeline deployment. Make sure you are logged in to the AWS account!${NC}"
        fi
    fi
else
    ACCOUNT_ID=$(aws sts get-caller-identity --query "Account" 2>/dev/null)
    if [[ $ACCOUNT_ID == '"000000000000"' ]]; then
        printf "${GREEN}deploying branch pipeline for branch ${CURRENT_BRANCH}${NC}"
        PIPELINE_BRANCH=$(git branch --show-current) npx cdk deploy cdk-service-pipeline
    else
        printf "${RED}Aborting pipeline deployment. Make sure you are logged in to the AWS account!${NC}"
    fi
fi
