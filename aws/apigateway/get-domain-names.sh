aws apigateway get-domain-names | jq -r '.items[]| .domainName+""'

