#!/bin/sh
# count number of drifted stacks
# false positives:
# tags added automatically by AWS being reported as drift
# known bug in aws that shows drift detection on certain tags

aws cloudformation list-exports --region eu-west-1
