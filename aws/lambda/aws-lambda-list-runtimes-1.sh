#!/usr/bin/env bash

aws lambda list-functions | jq ".Functions | group_by(.Runtime)|[.[]|{ (.[0].Runtime): [.[]|{ name: .FunctionName }] }]" > lambda-names.json

#!/usr/bin/env bash

#aws lambda list-functions | jq ".Functions | group_by(.Runtime)|[.[]|{ (.[0].Runtime): [.[]|{ name: .FunctionName, arn: .FunctionArn, description: .Description, modifydate: .LastModified, timeout: .Timeout, memory: .MemorySize, version: .Version,
#package: .packageType] }]"


#> lamba_functions_and_runtimes.json

#"FunctionName": "csa-d365-party-creator-lambda-non-prod",
#"FunctionArn": "arn:aws:lambda:eu-west-1:978605098368:function:csa-d365-party-creator-lambda-non-prod",
#"Runtime": "nodejs14.x",
#"Role": "arn:aws:iam::978605098368:role/CsaD365PartyCreatorNonPro-csad365partycreatorlambd-NYBKPGZ2OEKA",
#"Handler": "csa-d365-party-creator-lambda.handler",
#"CodeSize": 17827,
#"Description": "",
#"Timeout": 30,
#"MemorySize": 128,
#"LastModified": "2021-12-17T14:04:54.000+0000",
#"CodeSha256": "+atSwoNs5gKnUSbpI9KzQcaNyyaKA47uguEqSkbhtOg=",
#"Version": "$LATEST",
#"VpcConfig": {
#    "SubnetIds": [],
#    "SecurityGroupIds": [],
#    "VpcId": ""
#},
#"Environment": {
#    "Variables": {
#        "SNS_TOPIC_ARN": "arn:aws:sns:eu-west-1:978605098368:csa-d365-party-creator-topic-non-prod",
#        "D365_BASE_URL": "https://persgroep-accmaster.sandbox.operations.dynamics.com",
#        "STAGE": "NON_PROD",
#        "D365_TOKEN_PROVIDER_URL": "https://login.microsoftonline.com/persgroep.net"
#    }
#},
#"TracingConfig": {
#    "Mode": "PassThrough"
#},
#"RevisionId": "bfdffc24-a926-4880-939b-ba3cdbc1d5ea",
#"Layers": [
#    {
#        "Arn": "arn:aws:lambda:eu-west-1:978605098368:layer:csa-d365-party-creator-lambda-layer:41",
#        "CodeSize": 4329295
#    }
#],
#"PackageType": "Zip",
#"Architectures": [
#    "x86_64"
#]
#        }


