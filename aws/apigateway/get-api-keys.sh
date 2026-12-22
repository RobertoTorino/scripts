
aws apigateway get-api-keys | jq -r '.items[]| .id+" "+.name'


