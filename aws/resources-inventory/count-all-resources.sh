#!/bin/sh
# count all tagged resources

assume "$PROFILE"aws resourcegroupstaggingapi get-resources --region eu-west-1 > all-resources.json
grep -c ResourceARN all-resources.json
