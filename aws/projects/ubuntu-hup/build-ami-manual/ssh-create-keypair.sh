#!/bin/sh
# use -vvv for verbose logging.
# run this script to connect to the acceptance node.
# !the instance id can change after a new deployment.

aws ec2 create-key-pair --key-name HUPKeyPair.pem
