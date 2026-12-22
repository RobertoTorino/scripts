#!/usr/bin/env bash

aws cloudformation describe-stack-resources --stack-name subscription-service-sns-non-prod --query > [ResourceType] > resources.json
