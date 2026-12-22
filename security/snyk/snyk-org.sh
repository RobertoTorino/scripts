# get orgs

curl --include \
  --header "Content-Type: application/json; charset=utf-8" \
  --header "Authorization: token $SNYK" \
  'https://snyk.io/api/v1/orgs'

# get projects
curl --include \
     --header "Content-Type: application/json" \
     --header "Authorization: token $SNYK" \
  'https://snyk.io/api/v1/org/1ffd887e-c861-403b-9f97-c74dd0ac1aea/projects'# get vulnerabilities
curl --include \
  --request POST \
  --header "Content-Type: application/json" \
  --header "Authorization: token $SNYK" \
  'https://snyk.io/api/v1/org/1ffd887e-c861-403b-9f97-c74dd0ac1aea/project/8b7236f3-9a24-42d3-86eb-c94da7bc375f/aggregated-issues' > snyk-aggregated.json

# see high severity vulnerabilities that are not patched or ignored
curl --include \
     --request POST \
     --header "Content-Type: application/json" \
     --header "Authorization: token $SNYK" \
     --data-binary '{
       "filters": {
        "severities": [ "high" ],
        "types": [ "vuln" ],
        "ignored": false,
        "patched": false
      }
    }' \
  'https://snyk.io/api/v1/org/1ffd887e-c861-403b-9f97-c74dd0ac1aea/project/8b7236f3-9a24-42d3-86eb-c94da7bc375f/aggregated-issues' > snyk-high.json

curl --request POST \
   --header "Content-Type: application/json" \
   --header "Authorization: token <API_KEY>" \
  'https://snyk.io/api/v1/org/orgId/project/<PROJECT_ID>/issues' \
  | jq '"Vulnerability: \(.issues.vulnerabilities[].title) in \(.issues.vulnerabilities[].package)@\(.issues.vulnerabilities[].version) - \(.issues.vulnerabilities[].url)"'jq '"Vulnerability: \(.issues.vulnerabilities[].title) in \(.issues.vulnerabilities[].package)@\(.issues.vulnerabilities[].version) - \(.issues.vulnerabilities[].url)"'

jq '"Vulnerability: \(.issues[].issueData) in \(.issues[].package)@\(.issues[].version) - \(.issues[].url)"' snyk-high.json

curl --include \
  --header "Content-Type: application/json; charset=utf-8" \
  --header "Authorization: token $SNYK" \
'https://api.snyk.io/api/v1/reporting/counts/issues/latest?groupBy=severity'
