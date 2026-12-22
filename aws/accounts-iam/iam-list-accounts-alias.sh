#!/bin/bash

aws iam list-account-aliases | jq -r
aws iam list-account-aliases | jq -c
aws iam list-account-aliases | jq -s


Validate IAM Role Permissions
aws sts get-caller-identity
