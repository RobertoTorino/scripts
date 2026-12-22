#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

# get engine versions
# aws rds describe-db-engine-versions --engine oracle-ee --query "DBEngineVersions[*].EngineVersion" --output json > oracle-engine-versions.json

# describe option groups
# aws rds describe-option-groups --query "OptionGroupsList[*].OptionGroupName" --output table

 aws rds describe-option-groups \
      --option-group-name prod-ora-rds-stack-optiongroup96b0b769-1286c8uopts2z \
      --output json > ee-prod-ora-rds-stack.json

