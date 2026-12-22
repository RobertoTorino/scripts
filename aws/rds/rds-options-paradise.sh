#!/bin/sh

alias assume="source assume"
PROFILE="PARADISE-PROD-691915824634"
# PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

# get engine versions
# aws rds describe-db-engine-versions --engine oracle-ee --query "DBEngineVersions[*].EngineVersion" --output json > oracle-engine-versions.json

aws rds describe-option-groups \
      --option-group-name paradiseprodrdsstack-prodoracleoptiongroup47382782-3oxguatvxgr7 \
      --output json > ee-paradise.json
