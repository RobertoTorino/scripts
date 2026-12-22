#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

aws rds describe-db-instances --db-instance-identifier po1ebn4dwoj2drv --output json > db-properties-lvk-nl.json
