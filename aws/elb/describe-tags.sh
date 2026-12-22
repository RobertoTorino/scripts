#!/bin/sh

alias assume="source assume"
PROFILE="LVK-PROD-ADMIN-314842100699"
assume $PROFILE

RESOURCE=arn:aws:elasticloadbalancing:eu-west-1:314842100699:loadbalancer/app/prod-ECSSe-BYVAB65RVO7Z/1bacdb403eb7a502

aws elbv2 describe-tags --output json --resource-arns $RESOURCE > resource-tags.json
