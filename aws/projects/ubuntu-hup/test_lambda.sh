#!/bin/sh
# Local Lambda testing with SAM
# 1. Check if Docker is running.
# 2. Synthesize the CDK template.
# 3. Log into your AWS account.
# 4. Build the Application.
# 5. Use your cdk template (example: ../cdk.out/ParadiseProdImageBuilderStack.template.json).
# 6. Extract Lambda function logical IDs from the CDK output template.
# 7. Output the target Lambda ID.
# 8. Run and test the function.

alias assume="source assume"
assume PARADISE-PROD-691915824634
STACK_NAME=ParadiseProdImageBuilderStack.template.json
SYNTH_STACK=ParadiseProdImageBuilderStack

# Check if Docker is running
if ! docker info >/dev/null 2>&1; then
  echo "Docker is not running. Attempting to start Docker..."

  if [ "$(uname)" = "Darwin" ]; then
    # For macOS with Docker Desktop, use the following (this assumes Docker Desktop is installed):
    open --background -a Docker
    echo "Starting Docker Desktop on macOS."

    # Wait until Docker is fully running
    while ! docker info >/dev/null 2>&1; do
        echo "Waiting for Docker to start..."
        sleep 3
    done
    echo "Docker Desktop is running."
  else
    echo "Please start Docker manually."
    exit 1
  fi
fi

# Build CDK templates
cd .. || exit
cdk synth -q --no-staging $SYNTH_STACK || { echo "CDK synth failed. Exiting."; exit 1; }
cd lambda || exit

# create event.json
cat > event-ssm.json <<EOL
{
  "parameter_name": "/custom/ubuntu/ami-id",
  "tag_key": "CreatedBy",
  "tag_value": "EC2 Image Builder",
  "description": "AWS Image Builder Recipe For Ubuntu",
  "dry_run": true
}
EOL

# Log into AWS with SSO
# aws sso login || { echo "AWS SSO login failed. Exiting."; exit 1; }
ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
printf "You are working in AWS account: " && printf "$ID - " && printf "$ALIAS"; echo

# Clean Go modules and build the Go Lambda executable
go mod tidy
GOOS=linux GOARCH=amd64 go build -o main || { echo "Go build failed. Exiting."; exit 1; }
zip --junk-paths main.zip main || { echo "Zip creation failed. Exiting."; exit 1; }

# Extract Lambda function logical IDs from the CDK output template
template_file="../cdk.out/$STACK_NAME"
lambda_logical_ids=$(jq -r '.Resources | to_entries[] | select(.value.Type == "AWS::Lambda::Function") | .key' "$template_file")

# Convert the list of logical IDs into an array
lambda_ids_array=($lambda_logical_ids)

# Initialize a variable to hold the specific Lambda function's ID
target_lambda_id=""

# Loop through the array to find the specific Lambda function ID
for id in "${lambda_ids_array[@]}"; do
  if [[ $id == ImageBuilderInstanceFunction* ]]; then
    target_lambda_id="$id"
    break
  fi
done

# Check if the target Lambda function ID was found
if [ -z "$target_lambda_id" ]; then
  echo "Error: No target Lambda function found in the JSON file."
  echo "Possible options in your template:" "${lambda_ids_array[@]}"
  exit 1
fi

# Output the target Lambda function's ID
echo "The logical ID of the target Lambda function is: $target_lambda_id"

# Test Lambda with SAM
sam local invoke "$target_lambda_id" -e event-ssm.json --docker-volume-basedir --no-event -t ../cdk.out/$STACK_NAME || { echo "SAM invoke failed. Exiting."; exit 1; }
# debug: sam local invoke FunctionName --debug
# show logs: sam local logs FunctionName
