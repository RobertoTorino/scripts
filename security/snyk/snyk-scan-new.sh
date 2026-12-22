#!/bin/bash

echo "the latest version of Snyk will be installed..."
npm i -g snyk@latest
echo "snyk version:"; snyk version
if ! npm i -g snyk@latest; then { echo "❌ Failed to install Snyk, aborting." ; exit 1; } fi
echo "✅ Snyk installed successful! ✨ ✨ "

echo "scan the cloudformation templates for misconfigurations and vulnerabilities..."
snyk iac test --json-file-output=./snyk-iac-reports/snyk-iac-scan-reports.json
if ! snyk iac test ; then { echo "❌ Vulnerabilities and/or misconfigurations found ❌ !
❌ Scan completed with errors! Check the Snyk report in the snyk-iac-reports folder!"; exit 1; } fi

echo "✅ Scan completed! ✨ ✨ "
echo "The detailed Snyk scan report can be found in the snyk-iac-reports folder."
