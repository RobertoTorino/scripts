#!/bin/zsh

#alias assume="source assume"
#PROFILE="paradise-non-prod "
#assume $PROFILE

alias assume="source assume"
PROFILE="paradise-prod"
assume $PROFILE

# Set the cutoff to everything before 2025
THRESHOLD="2026-03-01"

# 1. Find all AMIs older than the threshold
AMI_LIST=$(aws ec2 describe-images \
    --owners self \
    --query "Images[?CreationDate < '$THRESHOLD'].ImageId" \
    --output text)

# Check if AMI_LIST is empty or just says 'None'
if [[ -z "$AMI_LIST" || "$AMI_LIST" == "None" ]]; then
    echo "No old AMIs found."
else
    # 2. Iterate through each AMI
    for ami in $=AMI_LIST; do
        # Get all snapshots tied to this AMI
        SNAP_IDS=$(aws ec2 describe-images \
            --image-ids "$ami" \
            --query "Images[0].BlockDeviceMappings[].Ebs.SnapshotId" \
            --output text)

        echo "Deregistering parent AMI: $ami"
        aws ec2 deregister-image --image-id "$ami"

        # 3. Delete the now-unlocked snapshots
        for snap in $=SNAP_IDS; do
            if [[ "$snap" != "None" && -n "$snap" ]]; then
                echo "Deleting Snapshot: $snap"
                aws ec2 delete-snapshot --snapshot-id "$snap"
            fi
        done
    done
fi

echo "Cleanup finished. Checking current count..."
aws ec2 describe-snapshots --owner-ids self --query "length(Snapshots)"
