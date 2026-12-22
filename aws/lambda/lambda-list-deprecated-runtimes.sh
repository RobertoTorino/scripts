#!/usr/bin/env bash

ALIAS=$(aws iam list-account-aliases --query "AccountAliases" --output text)
CALLER_ID=$(aws sts get-caller-identity --query "Account" --output text)

echo 'AWS_ACCOUNT:' "$ALIAS" - "$CALLER_ID"
aws lambda list-functions \
        --function-version ALL \
        --master-region ALL \
        --output table \
        --query 'Functions[?Runtime==`nodejs12.x` || Runtime==`python3.6` || Runtime==`python2.7` || Runtime==`ruby2.5` || Runtime==`nodejs12.x` || Runtime==`nodejs10.x` || Runtime==`nodejs8.10` || Runtime==`nodejs6.10` || Runtime==`nodejs4.3-edge` || Runtime==`nodejs4.3` || Runtime==`nodejs` || Runtime==`dotnetcore3.1` || Runtime==`dotnetcore2.1` || Runtime==`dotnetcore2.0` || Runtime==`dotnetcore1.0`].[FunctionName,Runtime,Version,FunctionArn]' \
        > ./deprecated/datasquad-prod-edge.cfg \
        && \
aws lambda list-functions \
        --function-version ALL \
        --output table \
        --query 'Functions[?Runtime==`nodejs12.x` || Runtime==`python3.6` || Runtime==`python2.7` || Runtime==`ruby2.5` || Runtime==`nodejs12.x` || Runtime==`nodejs10.x` || Runtime==`nodejs8.10` || Runtime==`nodejs6.10` || Runtime==`nodejs4.3-edge` || Runtime==`nodejs4.3` || Runtime==`nodejs` || Runtime==`dotnetcore3.1` || Runtime==`dotnetcore2.1` || Runtime==`dotnetcore2.0` || Runtime==`dotnetcore1.0`].[FunctionName,Runtime,Version,FunctionArn]' \
        > ./deprecated/-prod.cfg

