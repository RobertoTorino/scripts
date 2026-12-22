#!/bin/sh

aws ec2 describe-network-interfaces \
  --filters Name=group-id,Values=sgr-024cf2ffbf58da534 \
  --region eu-west-1 \
  --output json \
