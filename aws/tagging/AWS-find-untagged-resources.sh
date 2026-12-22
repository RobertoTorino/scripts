aws resourcegroupstaggingapi get-resources --tags-per-page 100 | jq '.ResourceTagMappingList[] | select(contains({Tags: [{Key: "Application"}, {Key: "CNCA"} ]}) | not)' > no-tags.txt
aws resourcegroupstaggingapi get-resources --tags-per-page 100 | jq '.ResourceTagMappingList[] | select(all(;contains({Tags: [{Key: "Application"}, {Key: "CNCA"} ]}) | not)' > no-tags.txt
aws resourcegroupstaggingapi get-resources --tags-per-page 100 | jq ".ResourceTagMappingList[] | select(all(;contains({Tags: [{Key: "Application"}] "
aws resourcegroupstaggingapi get-resources --tags-per-page 100 | jq '.ResourceTagMappingList[] | select(contains({Tags: [{Key: "Application", Key: "CNCA"} ] | not })'
aws resourcegroupstaggingapi get-resources --tags-per-page 100 | jq '.ResourceTagMappingList[] | select(contains({Tags: [{"Key": "Application"}]}) | not )'
aws resource\groupstaggingapi get-resources --tags-per-page 100 | jq '.ResourceTagMappingList[] | select(contains({Tags: [{Key: "Application"} ]}) | not)' > no-tags.txt
aws resourcegroupstaggingapi get-resources --tags-per-page 100 | jq '.ResourceTagMappingList[] | select(all(;contains({Tags: [{Key: "Application"}, {Key: "CNCA"} ]}) | not)' > no-tags.txt
