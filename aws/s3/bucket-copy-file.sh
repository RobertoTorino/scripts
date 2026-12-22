#!/bin/sh

PROFILE=LVK-PROD-314842100699
aws sso login --profile $PROFILE

# source bucket and key s3://dpg-acc-aria-report-handler-reports/aria-acc/dpg_ci_full_raw_gl_detail-20230204-142131.csv
# destination bucket s3://dpg-csdp-data-acc/staging/snapshots/aria/2023-02-04/

#aws s3api copy-object --copy-source <sourcebucket + key> \
#--key <destination key> \
#--bucket <destination bucket> \
#--acl bucket-owner-full-control --debug
#
## example
#aws s3api copy-object --copy-source dpg-acc-aria-report-handler-reports/aria-acc/dpg_ci_full_raw_gl_detail-20230204-142131.csv \
#--key staging/snapshots/aria/2023-02-04/dpg_ci_full_raw_gl_detail-20230204-142131.csv \
#--bucket dpg-csdp-data-acc \
#--server-side-encryption AES256 \
#--acl bucket-owner-full-control --debug

# Copy complete folder with all files
aws s3 cp s3://cnca-restore-testing-bucket/Backup/ s3://lvk-restore-testing-bucket/Backup/ \
--recursive \
--acl bucket-owner-full-control --debug
