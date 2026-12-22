#!/bin/sh

PROFILE=LVK-PROD-314842100699
aws sso login --profile $PROFILE

# Copy complete folder with all files
aws s3 cp s3://cnca-restore-testing-bucket/Backup/ s3://lvk-restore-testing-bucket/Backup/ \
--recursive \
--acl bucket-owner-full-control --debug
