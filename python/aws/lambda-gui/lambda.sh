#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

start_script() {
assume "$PROFILE"; 

DATE=$(date +%Y-%m-%d-%H:%M:%S)
echo "[\"$DATE\"]" > "$PROFILE"_scandate.json
echo "[\"$DATE\"]" > ../lambda-scandate.json

ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo "$ID" > "$PROFILE"-id.json && echo "$ALIAS" > "$PROFILE"-alias.json

# Use AWK to create a .json formatted file.
awk ' BEGIN { print "[" ; }  { print " {\n" "   \"accountId\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' "$PROFILE"-id.json > "$PROFILE"_id.json
awk ' BEGIN { print "[" ; }  { print " {\n" "   \"alias\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' "$PROFILE"-alias.json > "$PROFILE"_alias.json

aws lambda list-functions --output json | jq -r '{"Functions": [.Functions[] | select(.FunctionName | startswith("dpg-") | not)]}' > "$PROFILE"_details.json

# Use AWK to create a .json formatted file.
awk '/FunctionName/{++cnt} END {print cnt}' "$PROFILE"_details.json > "$PROFILE"-functions.txt

awk ' BEGIN { print "["; }   { print " {\n" "   \"lambdaFunction\": " ($1 == "" ? 0 : $1) "\n  }" } END { print "]" } ' "$PROFILE"-functions.txt > "$PROFILE"_count.json

echo "Removed following redundant files:"
rm -rvf "$PROFILE"-id.json "$PROFILE"-alias.json "$PROFILE"-functions.txt

pwd
pwd
echo "Move files to output folder:"
mv ./*.json ../../../../source/_shared/output/output-lambda/

}

start_script
