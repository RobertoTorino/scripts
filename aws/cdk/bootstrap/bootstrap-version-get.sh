#!/bin/sh
# get the version of your bootsrap template

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

# method one
aws ssm get-parameters --name '/cdk-bootstrap/hnb659fds/version' --query 'Parameters[0].Value'| jq '.|fromjson'
aws ssm get-parameter --name "/cdk-bootstrap/hnb659fds/version"

# different methods: cdk-bootstrap/hnb659fds/version
aws ssm get-parameter --name "hnb659fds"
aws ssm get-parameter --name "/cdk-bootstrap/hnb659fds/version"
aws ssm get-parameters --name "/cdk-bootstrap/hnb659fds/version" --query "Parameters[0].Value"

# method two
ALIAS=$(aws iam list-account-aliases --query "AccountAliases" --output text)
CALLER_ID=$(aws sts get-caller-identity --query "Account" --output text)
BOOTSTRAP=$(aws ssm get-parameters --region 'us-east-1' --name '/cdk-bootstrap/hnb659fds/version' --query 'Parameters[0].Value')
echo
echo "\033[1;92mYour current CDK Bootstrap version in AWS account: $ALIAS - $CALLER_ID is: $BOOTSTRAP\033[0m"
