#!/bin/sh
# use --debug for verbose logging.

alias assume="source assume"
PROFILE="PARADISE-NONPROD-715510619576"
assume $PROFILE

# IMAGE_ID="ami-0ce59e428fbc7005c"
SNAPSHOT_ID="snap-007dcbb35bc0d2d0f"

# aws ec2 describe-images --image-ids $IMAGE_ID

# Then deregister the image and delete the snapshot:
# aws ec2 deregister-image --image-id $IMAGE_ID
aws ec2 delete-snapshot --snapshot-id $SNAPSHOT_ID
