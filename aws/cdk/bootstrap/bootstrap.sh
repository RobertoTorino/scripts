#!/bin/sh
# Bootstrap your AWS account
# Reference: https://docs.aws.amazon.com/cdk/v2/guide/bootstrapping.html
# CDK bootstrap creates a "CloudFormationExecutionRole" that CloudFormation assumes to deploy your stack.

alias assume="source assume"
PROFILE="LVK-BUILD-ADMIN-035288788583"
assume $PROFILE;

# Bootstrap your AWS account for the AWS CDK and set the tags:
cdk bootstrap aws://035288788583/eu-west-1 aws://035288788583/us-east-1 \
  --tags Application=cdk-toolkit \
  --tags Stage=non-prod

# Check bootstrap version.
# printf "AWS CDK Bootstrap version = " && aws ssm get-parameters --name '/cdk-bootstrap/hnb659fds/version' --query 'Parameters[0].Value'
