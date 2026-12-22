#!/bin/zsh
# get crowdstrike compliance instance-id and instance-name

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

# omnichannel
# jq -s '[ .[0] + .[1] | group_by(.ResourceId)[] | select(length > 1) | add ]' <(aws configservice get-compliance-details-by-config-rule --config-rule-name OrgConfigRule-dpg-custom-config-rule-edr-cf-qioe1ysv --query 'EvaluationResults[*].{ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId,ComplianceType:ComplianceType,ResultRecordedTime:ResultRecordedTime}' | sed 's/AWS::SSM::ManagedInstanceInventory\///') <(aws ec2 describe-instances | jq -r '.Reservations[].Instances[] |  {ResourceId: .InstanceId, Name: (try (.Tags[]|select(.Key=="Name")|.Value) // "empty")}' | jq -s .) | jq -r '(map(keys) | add | unique) as $cols | map(. as $row | $cols | map($row[.])) as $rows | $cols, $rows[] | @csv'

# css
jq -s '[ .[0] + .[1] | group_by(.ResourceId)[] | select(length > 1) | add ]' <(aws configservice get-compliance-details-by-config-rule --config-rule-name OrgConfigRule-dpg-custom-config-rule-edr-cf-qioe1ysv --query 'EvaluationResults[*].{ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId,ComplianceType:ComplianceType,ResultRecordedTime:ResultRecordedTime}' | sed 's/AWS::SSM::ManagedInstanceInventory\///') <(aws ec2 describe-instances | jq -r '.Reservations[].Instances[] |  {ResourceId: .InstanceId, Name: (try (.Tags[]|select(.Key=="Name")|.Value) // "empty")}' | jq -s .) | jq -r '(map(keys) | add | unique) as $cols | map(. as $row | $cols | map($row[.])) as $rows | $cols, $rows[] | @csv'
