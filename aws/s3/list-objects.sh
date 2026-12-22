#!/usr/bin/env bash
## use aws-costexplorer output to list the size of a bucket and the items stored within.
aws s3api list-objects-v2 --bucket [bucket name here] --output json --query "[sum(Contents[].Size), length(Contents[])]"
