#!/bin/zsh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_e0UrIld2m"
OUTPUT_FILE="mfa_users_report.txt"
NEXT_TOKEN=""

echo "Starting high-speed parallel scan of 16k users..."
echo "Results will be saved to: $OUTPUT_FILE"
> "$OUTPUT_FILE"

# Function to check a single user (exported for xargs)
check_user() {
    local username=$1
    local pool_id=$2
    # Fetch the preferred MFA setting specifically
    local mfa=$(aws cognito-idp admin-get-user --user-pool-id "$pool_id" --username "$username" --query 'PreferredMfaSetting' --output text 2>/dev/null)

    # If MFA is set and not "None" or "Disabled"
    if [[ "$mfa" != "None" && "$mfa" != "null" && -n "$mfa" ]]; then
        echo "Username: $username | MFA: $mfa"
    fi
}

# Export the function so xargs can see it
export -f check_user

while : ; do
    # 1. Get a batch of usernames
    if [[ -z "$NEXT_TOKEN" ]]; then
        RESPONSE=$(aws cognito-idp list-users --user-pool-id "$USER_POOL_ID" --limit 60)
    else
        RESPONSE=$(aws cognito-idp list-users --user-pool-id "$USER_POOL_ID" --limit 60 --pagination-token "$NEXT_TOKEN")
    fi

    # 2. Pass the usernames to xargs for parallel processing (10 threads)
    echo "$RESPONSE" | jq -r '.Users[].Username' | xargs -P 10 -I {} zsh -c "check_user '{}' '$USER_POOL_ID'" >> "$OUTPUT_FILE"

    # 3. Handle pagination
    NEXT_TOKEN=$(echo "$RESPONSE" | jq -r '.PaginationToken // empty')

    # Progress update to console
    echo -n "."

    if [[ -z "$NEXT_TOKEN" ]]; then
        break
    fi
done

echo "\n--------------------------------------------------------"
echo "Scan Complete! Check $OUTPUT_FILE for the list of users."

