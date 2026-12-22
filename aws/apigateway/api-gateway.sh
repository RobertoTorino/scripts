#!/bin/sh
# usage get_api_key some-name

function get_api_key {
    value=$(aws apigateway get-api-keys --query "items[?name=='${1}'].value" --include-values --output json );
    echo "${value}";
}

#aws apigateway get-api-keys --include-values --no-paginate --output json
#aws apigateway get-api-keys --page-size 2000 > keys.json
#aws apigateway get-api-keys | jq -r '.items [] | .id+" "+.name'
#aws apigateway get-rest-apis | jq -r '.items[ ] | .id+" "+.name'
