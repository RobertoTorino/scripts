#!/bin/sh
#bootstrap your aws account for cdk with tags

ALIAS=$(aws iam list-account-aliases --query "AccountAliases" --output text)
CALLER_ID=$(aws sts get-caller-identity --query "Account" --output text)
BOOTSTRAP=$(aws ssm get-parameters --name '/cdk-bootstrap/hnb659fds/version' --query 'Parameters[0].Value')
echo

cdk bootstrap aws://009919116310/eu-west-1 \
              --tags cnca=csa-cdk-toolkit \
              --tags stage=prod \
              --tags region=us-east-1 \
              --tags squad=css \
              --tags infrastructure=cloudformation

# /Users/wolf003/IdeaProjects/__app-_scripts/_output.dir
cdk bootstrap aws://978605098368/eu-west-1
cdk bootstrap 978605098368/eu-west-1 978605098368/eu-central-1
