#!/bin/zsh
# add tag to not tagged resources
# aws resourcegroupstaggingapi tag-resources \
--resource-arn-list "arn:aws:events:eu-west-1:accountid:rule/AutoScalingManagedRule" \
--tags stage=prod,squad=cloud-it,cnca=rule#{

