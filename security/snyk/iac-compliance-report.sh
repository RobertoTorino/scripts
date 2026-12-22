#!/bin/bash

# Test your iac with snyk (optional debug mode = -d)
now=$(date +"%d-%m-%Y-%T")

echo "Remove old test files:"
rm -rvf ../test/*.html

cd .. || exit

# snyk code test --json -d | snyk-to-html -o test/snyk-code-"${now}".html && open test/snyk-code-"${now}".html
# snyk test --json --all-sub-projects -d | snyk-to-html -o test/snyk-test-"${now}".html && open test/snyk-test-"${now}".html


# For the IaC scan
cdk synth -q
cd cdk.out || exit
snyk iac test --json | snyk-to-html -d > ../test/snyk-iac-"${now}".html && open ../test/snyk-iac-"${now}".html
