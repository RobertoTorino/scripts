#!/bin/sh
# use -vvv for verbose logging.
# run this script to connect to the acceptance node.
# !the instance id can change after a new deployment.

alias assume="source assume"
PROFILE="PARADISE-NONPROD-715510619576"
assume $PROFILE

cd || exit

ssh -vvv -i ~/.certs/HUPKeyPair.pem ubuntu@10.233.64.167
