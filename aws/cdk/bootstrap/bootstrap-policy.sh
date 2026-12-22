#!/bin/sh
# Set the terminal you use here: cli-help or zsh or another..

alias assume="source assume"
PROFILE="SANDBOX-ADMIN-983082685788"
assume $PROFILE;

# Create a custom policy in IAM:
aws iam create-policy \
  --policy-name cdkCFExecutionPolicy \
  --policy-document file://cdk-cf-execution-policy.json \
  --description "Special bootstrap policy for the AWS CDK toolkit." \
  --tags '{"Key": "Application", "Value": "cdk-toolkit"}' '{"Key": "Stage", "Value": "test"}'

