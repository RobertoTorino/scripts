#!/bin/bash

DATEANDTIME=$(date)
echo " ℹ️  deployment started at: $DATEANDTIME"
echo "----------------------------------------------------------------------------------"

echo " ℹ️ show installed versions"
echo " ℹ️ cdk version: " ; cdk --version ; echo "npm version: " ; npm -v ; echo "typescript: " ; tsc -v
echo "----------------------------------------------------------------------------------"

echo " ℹ️ show current dir: " ; pwd
echo " ℹ️ change dir to deployment/cdk: " ; cd ../|| return
echo " ℹ️ show current dir: " ; pwd
echo "----------------------------------------------------------------------------------"

echo " ℹ️ list stacks: " ; cdk ls
echo " ℹ️ start deployment of stacks..." ; cdk deploy --require-approval=never --verbose

echo "----------------------------------------------------------------------------------"
echo " ✅ Deployment completed! ✨ ✨ "
echo "----------------------------------------------------------------------------------"

