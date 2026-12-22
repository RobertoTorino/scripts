#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

# "PARADISE-PROD-691915824634"
# "PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

# get engine versions EE
# aws rds describe-db-engine-versions -\
# -engine oracle-ee \
# --query "DBEngineVersions[*].EngineVersion" \
# --output json > oracle-ee-engine-versions.json

# get engine versions SE
aws rds describe-db-engine-versions \
    --engine oracle-se2 \
    --query "DBEngineVersions[*].EngineVersion" \
    --output json > oracle-se-engine-versions.json
