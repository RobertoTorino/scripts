#!/bin/sh

# delete tags
aws sns delete-topic \
    --topic-arn "arn:aws:sns:eu-west-1:980553715119:CodeStarNotifications-slack-configuration-f7c2715a6aa4c41819f39f1c341a9059e0dc6f96"
