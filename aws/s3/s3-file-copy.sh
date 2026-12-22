#!/bin/bash

#CHECK OWNERSHIP:
aws s3api get-object-acl --bucket distribution-ftp-bucket-qa --key 2021-12-18_PZWA.jsonl > file_owner.json

#COPY OBJECT WITH FULL CONTROL TO NEW OWNER:
aws s3api copy-object --copy-source --key paper-delivery-service-edition-delivery-non-prod/PZSD_2021-12-04_2021-12-02-10-56-50.jsonl --bucket distribution-ftp-bucket-qa/2021-12-04_PZSD.jsonl --acl bucket-owner-full-control
aws s3 sync s3://paper-delivery-service-edition-delivery-non-prod/PZSD_2021-12-04_2021-12-02-10-56-50.jsonl s3://distribution-ftp-bucket-qa/2021-12-04_PZSD.jsonl --acl bucket-owner-full-control
aws s3 ls --recursive s3://distribution-ftp-bucket-qa --summarize > bucket-contents-target.json
aws s3 ls s3://distribution-ftp-bucket-qa --recursive --human-readable --summarize > distribution_bucket.json

#create_date          size      path/name
#2021-12-16 15:42:47  224 Bytes 2021-12-16_PZWA.jsonl
#2021-12-16 15:42:57    4.0 MiB 2021-12-17_PZWA.jsonl
#2021-12-16 16:32:26    3.9 MiB 2021-12-18_PZWA.jsonl
