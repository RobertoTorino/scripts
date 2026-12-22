#!/bin/sh
# !the instance id can change after a new deployment.

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

REGION="eu-west-1"  # Change to your desired region
ACCOUNT_ID=$(aws sts get-caller-identity --query "Account" --output text)

# Get the list of pipelines
PIPELINES=$(aws codepipeline list-pipelines --query "pipelines[*].name" --output text --region "$REGION")

# Check if pipelines exist
if [ -z "$PIPELINES" ]; then
  echo "No pipelines found in region $REGION."
  exit 1
fi

# Construct ARNs and display
echo "Pipelines and their ARNs in region $REGION:"
for PIPELINE in $PIPELINES; do
  ARN="arn:aws:codepipeline:$REGION:$ACCOUNT_ID:$PIPELINE"
  echo "Pipeline: $PIPELINE"
  echo "ARN: $ARN"
  echo ""
done
