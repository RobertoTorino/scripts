#!/bin/sh
# use --debug for verbose logging.
# run this script to connect to the acceptance node.
# !the instance id can change after a new deployment.

alias assume="source assume"
PROFILE="PARADISE-NONPROD-715510619576"
assume "$PROFILE"

INSTANCE_ID="i-0cb3f35e9c1eac556"

aws ec2 start-instances --instance-ids ${INSTANCE_ID}
aws ec2 stop-instances --instance-ids ${INSTANCE_ID}
aws ec2 reboot-instances --instance-ids ${INSTANCE_ID}
