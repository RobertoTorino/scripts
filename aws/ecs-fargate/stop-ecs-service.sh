#!/bin/sh

aws ecs update-service --cluster $CLUSTER_NAME --service $SERVICE_NAME --desired-count 0
