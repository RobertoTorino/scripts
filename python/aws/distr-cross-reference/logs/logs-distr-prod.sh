#!/bin/sh
# Set output color.
export TERM=xterm-256color
# Record the start time.
start_time=$(date +%s)

# reference: https://docs.commonfate.io/granted/getting-started
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
#PROFILE="LVK-NONPROD-801408737207"

# cd ../../_shared/output/output-logs-data || exit

start_script() {
    for profile in $PROFILE; do
        if ! assume "$profile"; then
            echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403. ! Api error ForbiddenException: No access.
!Check your profiles in .aws/config. You are not authorized or not logged in to this account!"
            exit 1
        fi

DATE=$(date +%Y-%m-%d-%H:%M:%S)
echo "[\"$DATE\"]" > "$profile"_scandate.json
echo "[\"$DATE\"]" > ../loggroups-scandate.json

ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo "$ID" > "$profile"-id.json && echo "$ALIAS" > "$profile"-alias.json

# Use AWK to create a .json formatted file.
awk ' BEGIN { print "[" ; }  { print " {\n" "   \"accountId\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' "$profile"-id.json > "$profile"_id.json
awk ' BEGIN { print "[" ; }  { print " {\n" "   \"alias\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' "$profile"-alias.json > "$profile"_alias.json

rm -rvf "$profile"-log_result.json "$profile"_details.json
echo "Old files removed"

# Find all loggroups that contain "/aws/lambda/" and "prod".
for GROUP in $(aws logs describe-log-groups --max-items 15000 --output json | jq '[.logGroups[] | select(.logGroupName | test("/aws/lambda/") )]')""
do
echo "$GROUP" >> "$profile"-log_result.json #use >> when output to file else the .json file is incomplete.
done
# aws logs describe-log-groups --max-items 10000 --output json | jq '[.logGroups[] | select(.logGroupName | test("/aws/lambda/") and test("prod"; "i"))] | .[].logGroupName'
# aws logs describe-log-groups --max-items 10000 --output json | jq '[.logGroups[] | select(.logGroupName | test("/aws/lambda/") and test("prod"; "i"))] | .[].logGroupName' > "$profile"-log_result.json

# format json file
jq . "$profile"-log_result.json | less -R >> "$profile"_details.json

# Count the findings and make a json formatted file
awk '/logGroupName/{++cnt} END {print cnt}' "$profile"-log_result.json > "$profile"-log-result.txt
awk ' BEGIN { print "[" ; }  { print " {\n" "   \"logs\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' "$profile"-log-result.txt > "$profile"_count.json

echo "Removed following redundant files:"
rm -rvf "$profile"-id.json "$profile"-alias.json "$profile"-log-result.txt "$profile"-log_result.json

# Record the end time, calculate the duration and display the timeline.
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
