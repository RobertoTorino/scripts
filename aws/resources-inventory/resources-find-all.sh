#!/bin/bash
# for debug use: aws "command" --debug

aws resourcegroupstaggingapi get-resources \
  --region "eu-west-1" \
  --query 'ResourceTagMappingList[].ResourceARN' \
  --output table
