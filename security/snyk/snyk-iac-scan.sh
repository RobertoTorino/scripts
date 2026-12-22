#!/bin/bash

DATEANDTIME=$(date)
echo " ℹ️  Snyk Vulnerability scan started at: $DATEANDTIME"
echo "----------------------------------------------------------------------------------"

echo " ℹ️ the latest version of Snyk will be installed..."
npm i -g snyk@latest
echo " ℹ️ snyk version:" ; snyk version
echo "----------------------------------------------------------------------------------"

if ! npm i -g snyk@latest ; then { echo "❌ Failed to install Snyk, aborting." ; exit 1; } fi
echo " ✅ Snyk installed successful! ✨ ✨ "

echo "----------------------------------------------------------------------------------"
echo " ℹ️ show current dir " ; pwd
echo "----------------------------------------------------------------------------------"

cd ..||return; echo check current dir:; pwd
echo " ℹ️ change scan dir to:" ; pwd ; cd /cdk.out|| return
echo
echo "----------------------------------------------------------------------------------"

echo " ℹ️ scan the cloudformation templates for misconfigurations and vulnerabilities..."
snyk iac test cdk.out || true
if ! snyk iac test ; then { echo "❌ Vulnerabilities and/or misconfigurations found ❌ !
 ❌ Scan completed with errors!"; exit 1; } fi
echo "----------------------------------------------------------------------------------"

echo " ✅ Scan completed! ✨ ✨ "
echo
echo "----------------------------------------------------------------------------------"

echo "----------------------------------------------------------------------------------"
echo " ℹ️ show current dir " ; pwd
echo "----------------------------------------------------------------------------------"
