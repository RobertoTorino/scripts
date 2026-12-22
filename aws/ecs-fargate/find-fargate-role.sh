#!/bin/sh

alias assume="source assume"
# PROFILE="PARADISE-NONPROD-715510619576"
PROFILE="PARADISE-PROD-691915824634"

assume $PROFILE

#aws ecs describe-task-definition \
#  --task-definition rds-copy \
#  --query 'taskDefinition.{taskRoleArn:taskRoleArn,executionRoleArn:executionRoleArn}' \
#  --output table

aws rds describe-db-snapshot-attributes \
  --db-snapshot-identifier secopiedprodtest \
  --profile PARADISE-PROD-691915824634

aws rds modify-db-snapshot-attribute \
  --db-snapshot-identifier secopiedprodtest \
  --attribute-name restore \
  --values-to-add 715510619576 \
  --profile PARADISE-PROD-691915824634


I have another idea, first off I restored the prod logic to it's original state, now we have to use the logic for creating an rds from a snapshot ONLY for ACC and TEST, I already have that logic but can we simplify it, like we do with other resources, for nstance if environmenet = "Prod" create New RDS if not Create RDS from snapshot etc, so we don't have to create a complete new function for ACC/TEST. I hope you understand what I mean...
