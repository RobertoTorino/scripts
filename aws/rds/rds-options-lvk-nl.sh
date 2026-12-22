#!/bin/sh

alias assume="source assume"
PROFILE="PARADISE-PROD-691915824634"

# PROFILE="LVK-PROD-314842100699"

assume "$PROFILE"

# get engine versions
# aws rds describe-db-engine-versions --engine oracle-ee --query "DBEngineVersions[*].EngineVersion" --output json > oracle-engine-versions.json

# describe option groups
# aws rds describe-option-groups --query "OptionGroupsList[*].OptionGroupName" --output table

# aws rds describe-option-groups \
#     --option-group-name prod-lvk-be-persverkopers-rds-stack-prodlvkbepersverkopersrdsse21912e7cb09-1j485osrtccgg \
#     --output json > se2-prod-lvk-be-persverkopers-rds-stack.json

#a ws rds describe-option-groups \
#     --option-group-name prod-lvk-nl-persverkopers-rds-stack-prodlvknlpersverkopersrdsse2197692b3f1-1dsd1401dsfet \
#     --output json > se2-prod-lvk-nl-persverkopers-rds-stack.json

# aws rds describe-option-groups \
#      --option-group-name prod-ora-rds-stack-optiongroup96b0b769-1286c8uopts2z \
#      --output json > ee-prod-ora-rds-stack.json

aws rds describe-option-groups \
      --option-group-name prod-ora-rds-stack-optiongroup96b0b769-bjgkqfod1cwv \
      --output json > ee-prod-ora-rds-stack.json

# describe default optiongroup EE
# aws rds describe-option-group-options \
#    --engine oracle-ee \
#    --major-engine-version 19 \
#    --query "OptionGroupOptions[*].{Name:Name, Description:Description}" \
#    --output json > ee-optiongroup.json

# describe default optiongroup SE2
# aws rds describe-option-group-options \
#    --engine oracle-se2 \
#    --major-engine-version 19 \
#    --query "OptionGroupOptions[*].{Name:Name, Description:Description}" \
#    --output json > se2-optiongroup.json

