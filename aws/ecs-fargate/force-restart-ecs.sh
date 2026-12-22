#!/bin/bash

# Stop the service in the ecs cluster
CLUSTER_NAME=non-prod-lvk-nl-persverkopers
SERVICE_NAME=non-prod-ecs-lvk-nl-persverkopers

aws ecs update-service --cluster $CLUSTER_NAME --service $SERVICE_NAME --force-new-deployment
