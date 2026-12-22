#!/bin/bash

# test your iac with snyk (optional debug mode = -d)
now=$(date +"%d-%m-%Y-%T")

cd ../cdk.out || exit
snyk iac test --json | snyk-to-html -d > ../scripts/snyk-iac-scan-results-"${now}".html && open ../scripts/snyk-iac-scan-results-"${now}".html

