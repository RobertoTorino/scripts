#!/bin/bash
#pre or post in scrips-pre-or-post-in-cdk.json: "app": "sh cdk.sh pre && npx ts-node bin/stacks.ts && sh cdk.sh post"

DATEANDTIME=$(date)

echo "it is today: $DATEANDTIME"
echo

echo "the latest version of Snyk will be installed..."
npm i -g snyk@latest
echo "snyk version:"; snyk version
if ! npm i -g snyk@latest; then { echo "❌ Failed to install Snyk, aborting." ; exit 1; } fi
echo "✅ Snyk installed successful! ✨ ✨ "
echo

#cd ..||return; echo check current dir is:; pwd
#echo

echo "now scanning npm dependencies with Snyk..."
snyk test
if ! snyk test; then { echo "❌ Failed to scan dependencies, aborting." ; exit 1; } fi
echo "✅ npm dependencies scan finished! ✨ ✨ "
echo

echo "scan the cloudformation templates for misconfigurations and vulnerabilities..."
snyk iac test ./cdk.out --json-file-output=./snyk-iac-reports/snyk-iac-scan-reports.json
if [[ $? -ne 1 ]] ; then { echo "❌ Vulnerabilities and/or misconfigurations found ❌ !
❌ Scan completed, check the Snyk report in the snyk-iac-reports folder!"; exit 1; } fi
echo "✅ Scan completed! ✨ ✨ "
echo

echo "The detailed Snyk scan report can be found in the snyk-iac-reports folder."
echo
