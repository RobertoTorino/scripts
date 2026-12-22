#!/usr/bin/env bash

#aws lambda list-functions --region us-east-1 \
#--function-version ALL | jq ".Functions | group_by(.Runtime)|[.[]|{ (.[0].Runtime): [.[]|{ name: .FunctionName, description: .Description, runtime: .Runtime, version: .Version, arn: .FunctionArn }] }]"

#> aws-lamba-functions-runtimes-versions-us.json


#aws lambda list-functions --function-version ALL --region <REGION> --_output.dir text --query "Functions[?Runtime=='<RUNTIME>'].FunctionArn"

aws lambda list-functions --output table --query runtime

