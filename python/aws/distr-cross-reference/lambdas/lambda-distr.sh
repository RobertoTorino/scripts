#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"

echo "Old files removed to prevent duplicates"
# rm -rvf "$profile"-id.json "$profile"-alias.json "$profile"-functions.txt
rm -vf *.json

start_script() {
    for profile in $PROFILE; do
        if ! assume "$profile"; then
            echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403. ! Api error ForbiddenException: No access.
!Check your profiles in .aws/config. You are not authorized or not logged in to this account!"
            exit 1
        fi

DATE=$(date +%Y-%m-%d-%H:%M:%S)
echo "[\"$DATE\"]" > "$profile"_scandate.json
echo "[\"$DATE\"]" > ../lambda_scandate.json

ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo "$ID" > "$profile"-id.json && echo "$ALIAS" > "$profile"-alias.json

# Use AWK to create a .json formatted file.
awk ' BEGIN { print "[" ; }  { print " {\n" "   \"accountId\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' "$profile"-id.json > "$profile"_id.json
awk ' BEGIN { print "[" ; }  { print " {\n" "   \"alias\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' "$profile"-alias.json > "$profile"_alias.json

# aws lambda list-functions --output json > "$profile"_details.json
# aws lambda list-functions --output json | jq -r '[.Functions[] | select(.FunctionName | startswith("dpg-") | not)]' > "$profile"_details.json
aws lambda list-functions --output json | jq -r '{"Functions": [.Functions[] | select(.FunctionName | startswith("dpg-") | not)]}' > "$profile"_details.json

# Use AWK to create a .json formatted file.
awk '/FunctionName/{++cnt} END {print cnt}' "$profile"_details.json > "$profile"-functions.txt

# This awk command checks if the value in the first field is an empty string (""). If it is, it sets the count to zero; otherwise, it uses the value in the first field.
# This will result in a JSON structure with a count of zero (number format) when there are no occurrences of "FunctionName".
awk ' BEGIN { print "["; }   { print " {\n" "   \"lambdaFunction\": " ($1 == "" ? 0 : $1) "\n  }" } END { print "]" } ' "$profile"-functions.txt > "$profile"_count.json

echo "Removed following redundant files:"
rm -rvf "$profile"-id.json "$profile"-alias.json "$profile"-functions.txt

# Record the end time, calculate the duration, display the timeline.
end_time=$(date +%s)
duration=$((end_time - start_time))
echo "Process finished at: $(date -r $end_time)"
echo "Total duration: $duration seconds"

done
}

# Display menu to the user
echo "1. START LOGIC"
echo "2. QUIT SCRIPT"

read -p "SELECT AN OPTION: " option

case $option in
    1)
        start_script
        ;;
    2)
        echo "Exiting script."
        ;;
    *)
        echo "Invalid option. Exiting script."
        ;;
esac
