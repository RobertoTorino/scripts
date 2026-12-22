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

# JSON file to save the output
OUTPUT_FILE="pipelines_with_arns.json"

# Start building the JSON output
echo "[" > "$OUTPUT_FILE"

# Counter to track the number of pipelines
COUNT=0
TOTAL=$(echo "$PIPELINES" | wc -w)

# Construct ARNs and append to the JSON file
for PIPELINE in $PIPELINES; do
  COUNT=$((COUNT + 1))
  ARN="arn:aws:codepipeline:$REGION:$ACCOUNT_ID:$PIPELINE"
  echo "  {" >> "$OUTPUT_FILE"
  echo "    \"PipelineName\": \"$PIPELINE\"," >> "$OUTPUT_FILE"
  echo "    \"PipelineARN\": \"$ARN\"" >> "$OUTPUT_FILE"

  # Add a comma after the object unless it's the last one
  if [ "$COUNT" -lt "$TOTAL" ]; then
    echo "  }," >> "$OUTPUT_FILE"
  else
    echo "  }" >> "$OUTPUT_FILE"
  fi
done

# Close the JSON array
echo "]" >> "$OUTPUT_FILE"

echo "Pipelines and ARNs have been saved to $OUTPUT_FILE."
