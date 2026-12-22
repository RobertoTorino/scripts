#!/usr/bin/env bash

for group in $(aws logs describe-log-groups \
--query "logGroups[].[logGroupName]" \
--output text --no-paginate); do aws logs put-retention-policy \
--log-group-name "$group" \
--retention-in-days 30; done;
