#!/usr/bin/env bash

aws cloudformation list-stacks | jq  '.StackSummaries | [ group_by(.StackStatus)[] | { "status": .[0].StackStatus, "name": .[0].StackName, "count": (. | length) }]'
aws cloudformation detect-stack-drift --stack-name
aws cloudformation describe-stack-drift-detection-status --stack-drift-detection-id
aws cloudformation list-stacks | jq  '.StackSummaries |  "status": .[0].StackStatus, "name": .[0].StackName, | what) '
aws cloudformation list-stacks | jq  '.StackSummaries | [ group_by(.StackStatus)[] | { "stack": .[0].StackName, "state": .[0].StackStatus, "drift": .[0].DriftInformation } ]'
