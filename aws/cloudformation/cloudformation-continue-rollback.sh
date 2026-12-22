#!/bin/bash

STACK_NAME=non-prod-lvk-nl-persverkopers

# If the rollback has already started and is taking too long, attempt to force the stack to a completed state using:
aws cloudformation continue-update-rollback --stack-name $STACK_NAME
