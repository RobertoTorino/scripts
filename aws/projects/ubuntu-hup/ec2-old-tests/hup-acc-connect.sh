#!/bin/sh
# use --debug for verbose logging.
# run this script to connect to the acceptance node.
# !the instance id can change after a new deployment.

alias assume="source assume"
PROFILE="PARADISE-NONPROD-715510619576"
assume $PROFILE

aws ec2-instance-connect ssh --instance-id i-018fd88dc3adc29c5 \
    --connection-type eice \
    --eice-options endpointId=eice-00e864f83c0d87ba1 \
    --os-user ubuntu
