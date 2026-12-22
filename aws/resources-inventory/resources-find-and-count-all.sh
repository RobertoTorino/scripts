#!/bin/bash
# for debug use: aws "command" --debug

aws resourcegroupstaggingapi get-resources \
  --region "eu-west-1" \
  --query 'ResourceTagMappingList[].ResourceARN' > new-resources.json

# remove square brackets and do not print output file
sed -nEe 's/\[|\]|,//g' new-resources.json
awk 'END{ print NR }' new-resources.json;

sleep 30
kill -9 $PPID
