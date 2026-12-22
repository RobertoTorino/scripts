#!/bin/bash

s3list=$(aws s3 ls | awk  '{print $3}')
for s3dir in $s3list
do
    echo "$s3dir"
    aws s3 ls "s3://$s3dir"  --recursive --human-readable --summarize | grep "Total Size"
done
