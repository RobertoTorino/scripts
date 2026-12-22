#!/usr/bin/env bash

aws s3api list-objects-v2 --bucket dpp-logs-978605098368-eu-west-1-cfn --output json --query "[sum(Contents[].Size), length(Contents[])]" > "s3.json"
