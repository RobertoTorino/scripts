#!/bin/sh
alias assume="source assume"
PROFILE="LVK-PROD-ADMIN-314842100699"
#PROFILE="PARADISE-NONPROD-715510619576"

assume "$PROFILE"

# lvk
# INSTANCE_ID="i-0da27a6a1555043a5"
# INSTANCE_ID="i-05fb3fc3a05cc2cae"

# paradise-nonprod
# INSTANCE_ID="i-039dac3032f3a4de5"

INSTANCE_ID="i-0da27a6a1555043a5"

aws ssm describe-instance-information \
    --output json > "$PROFILE"_LIST_INSTANCES.json


#This query will give you an array of all CompliantCount values from the CompliantSummary within each item in ComplianceSummaryItems.
#To break down the query:
#ComplianceSummaryItems[*] selects all items within the ComplianceSummaryItems array.
#CompliantSummary.CompliantCount accesses the CompliantCount within each CompliantSummary of those items.
aws ssm list-compliance-summaries --region eu-west-1 --query 'ComplianceSummaryItems[*].CompliantSummary.CompliantCount'

#If you want to sum these counts, you will need to process this output further using a tool like jq. Here is an example of how you can do this:
aws ssm list-compliance-summaries --region eu-west-1 --query 'ComplianceSummaryItems[*].CompliantSummary.CompliantCount' | jq -s 'add'

#This query does the following:
#ComplianceSummaryItems[?ComplianceType==Patch] filters the items in the ComplianceSummaryItems array to include only those where ComplianceType is "Patch".
#CompliantSummary.CompliantCount retrieves the CompliantCount value from the filtered items.
aws ssm list-compliance-summaries --region eu-west-1 --query 'ComplianceSummaryItems[?ComplianceType==`Patch`].CompliantSummary.CompliantCount'
#This returns the CompliantCount for the ComplianceType "Patch" in an array.
#If you need just the value without the array,
#you can further refine it by adding [0] to extract the first (and only) element:
aws ssm list-compliance-summaries --region eu-west-1 --query 'ComplianceSummaryItems[?ComplianceType==`Patch`].CompliantSummary.CompliantCount | [0]'
aws ssm list-compliance-summaries --region eu-west-1 --query 'ComplianceSummaryItems[?ComplianceType==`Patch`].NonCompliantSummary.NonCompliantCount | [0]'

aws ec2 describe-instances --region eu-west-1 --query 'Reservations[].Instances[].{InstanceId: InstanceId, StateName: State.Name}'
aws ec2 describe-instances --region eu-west-1 --query 'Reservations[].Instances[].{InstanceId: InstanceId, StateName: State.Name, Name: Tags[?Key==`Name`].Value | [0]}'

aws ec2 describe-instances --region eu-west-1 --query 'Reservations[*].Instances[*].{InstanceId: InstanceId, StateName: State.Name}' --output json | jq '.[][]'
aws ec2 describe-instances --region eu-west-1 --query 'Reservations[*].Instances[*].{InstanceId: InstanceId, StateName: State.Name, Name: Tags[?Key==`Name`].Value | [0]}' --output json | jq '.[][]'

aws ec2 describe-instances --region eu-west-1 --query 'Reservations[].Instances[].{i-0edb9a8aeb2007cd9, StateName: State.Name, Name: Tags[?Key==`Name`].Value | [0]}'

