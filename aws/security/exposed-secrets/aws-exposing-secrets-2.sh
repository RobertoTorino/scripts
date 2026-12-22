#!/usr/bin/env bash

aws lambda list-functions | jq -r '[.Functions[]|{name: .FunctionName, env: .Environment.Variables}]|.[]|select(.env|length > 0)' > lambda.json
aws lambda list-functions | jq -r '[.Functions[]|{name: .FunctionName, env: .Environment.Variables}]|.[]|select(.env|length > 0)'


echo off
echo "Testing all Typescript Templates"


for i in custom-resource-ses
do
    echo Testing "$i"
    date
    cd return || $i
    task edge-of-tomorrow >../log/$i.log 2>../log/$i.err
    if  $? -eq 0;
    then
        echo ./✅ $i OK
    else
        echo ./❌ $i NOK
    fi
    cd ..
    echo "##############################"

done
echo "enter environment ('prod' without quotes)"
read -r environment

if [[ ( "prod" == "$environment" ) ]]; then
  echo "deploying to PROD"

  aws cloudformation package --template-file ./csa-security-hub-findings.yml --s3-bucket oplage-infrastructure --output-template-file ./packaged-csa-security-hub-findings-prod.yml

  aws cloudformation update-stack --stack-name prod-csa-security-hub-findings \
                --template-body file://packaged-csa-security-hub-findings-prod.yml \
                --parameters file://prod/prod-parameters.json \
                --tags Key=CNCA,Value=csa-security-hub-findings Key=Environment,Value=prod \
                --capabilities CAPABILITY_NAMED_IAM

  rm packaged-csa-security-hub-findings-prod.yml
else
    echo "invalid environment $environment"
fi