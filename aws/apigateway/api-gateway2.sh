#!/bin/bash

aws apigateway get-api-keys --page-size 2000 > keys.json

csa jq '.items | length' keys.json

--include-values
# for the values
