#!/usr/bin/env bash

AWS="aws --output json"
JQ="jq --raw-output"

for GROUP in $(aws kms list-keys --no-cli-pager | $JQ '.Keys[] | select (has("KeyArn")).KeyId')""
do
echo "$GROUP"
$AWS kms describe-key --key-id --output json --no-cli-pager --query KeyMetadata.CreationDate "$GROUP"
done

# steps to indentify and delete your KMS keys:
# list keys: aws kms list-keys
# run describe-key command for each CMK in order to identify any disabled keys available in the current AWS region:
# aws kms describe-key --key-id --no-cli-pager "fd1e9ed5-8376-486a-8c0e-bbb9ab962c4f"
#--key-id 8e1a0a1b-fa71-4077-8fde-e4cab5f1458c
#
#aws kms schedule-key-deletion --no-cli-pager
#--key-id 8e1a0a1b-fa71-4077-8fde-e4cab5f1458c
#--pending-window-in-days 7

#{
#    "KeyMetadata": {
#        "AWSAccountId": "980553715119",
#        "KeyId": "fd1e9ed5-8376-486a-8c0e-bbb9ab962c4f",
#        "Arn": "arn:aws:kms:eu-west-1:980553715119:key/fd1e9ed5-8376-486a-8c0e-bbb9ab962c4f",
#        "CreationDate": "2022-10-15T12:44:23.468000+02:00",
#        "Enabled": true,
#        "Description": "Created by compliance-pipeline-stack/compliance-resources",
#        "KeyUsage": "ENCRYPT_DECRYPT",
#        "KeyState": "Enabled",
#        "Origin": "AWS_KMS",
#        "KeyManager": "CUSTOMER",
#        "CustomerMasterKeySpec": "SYMMETRIC_DEFAULT",
#        "KeySpec": "SYMMETRIC_DEFAULT",
#        "EncryptionAlgorithms": [
#            "SYMMETRIC_DEFAULT"
#        ],
#        "MultiRegion": false
#    }
#}
