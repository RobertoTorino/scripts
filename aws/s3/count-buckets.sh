#!/bin/bash
# for debug use: aws "command" --debug
aws configservice get-discovered-resource-counts --resource-types "AWS::S3::Bucket"
