#!/bin/sh

alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE

USER_POOL_ID="eu-west-1_0h0t1OmCU"
USERNAME="YOUR_USER_NAME"

# Get all devices
DEVICES=$(aws cognito-idp admin-list-devices \
    --user-pool-id $USER_POOL_ID \
    --username $USERNAME \
    --query 'Devices[].DeviceKey' \
    --output text)

# Forget each device
for DEVICE_KEY in $DEVICES; do
    echo "Forgetting device: $DEVICE_KEY"
    aws cognito-idp admin-forget-device \
        --user-pool-id $USER_POOL_ID \
        --username $USERNAME \
        --device-key $DEVICE_KEY
done

echo "All devices forgotten for user: $USERNAME"
