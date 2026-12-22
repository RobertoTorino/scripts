#!/bin/sh
# Example
# Use AWS CDK to deploy only the resources that you use
# CDK bootstrap creates a "CloudFormationExecutionRole" that CloudFormation assumes to deploy your stack.
# CloudFormation uses this role to deploy locally with the "cdk deploy" command or through pipelines for CI/CD.
# To allow resources to be created with CDK, the CloudFormationExecutionRole has the
# "arn:aws:iam:aws:policy/AdministratorAccess" policy that grants full access to perform all actions.
# This policy goes against the least privilege principle.
# To restrict this policy, you can create a new policy and bootstrap with a new custom policy.

alias assume="source assume"
PROFILE="SANDBOX-ADMIN-983082685788"
assume $PROFILE;

aws iam delete-policy-version \
    --policy-arn arn:aws:iam::983082685788:policy/cdkCFExecutionPolicy \
    --version-id v18
