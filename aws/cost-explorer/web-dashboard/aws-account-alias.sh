#!/bin/sh

aws iam list-account-aliases --query AccountAliases --output json > x-account-id.json
