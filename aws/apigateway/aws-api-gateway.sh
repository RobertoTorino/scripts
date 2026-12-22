#!/bin/bash

aws apigateway get-api-keys | jq ".items | length"

#csa jq '.items | length' keys.json
