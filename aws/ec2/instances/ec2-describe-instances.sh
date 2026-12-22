#!/bin/sh
# for debug use: aws "command" --debug

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws ec2 describe-instances \
--query "Reservations[*].Instances[*].{PublicIP:PublicIpAddress,Type:InstanceType,InstanceId:InstanceId,Name:Tags[?Key=='Name']|[0].Value,Status:State.Name}"  \
--filters "Name=instance-state-name,Values=running" "Name=tag:Name,Values='*'" \
&&
aws configservice get-compliance-details-by-config-rule \
--config-rule-name OrgConfigRule-dpg-custom-config-rule-edr-cf-qioe1ysv \
--query "EvaluationResults[*].{ComplianceType:ComplianceType,ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId}" \
--output text|grep -iv spot|awk '{print $1","$2","$3","$4","$5}' > omni.csv

#aws ec2 describe-instances \
#--query "Reservations[*].Instances[*].{PublicIP:PublicIpAddress,Type:InstanceType,InstanceId:InstanceId,Name:Tags[?Key=='Name']|[0].Value,Status:State.Name}"  \
#--filters "Name=instance-state-name,Values=running" "Name=tag:Name,Values='*'" \
#--output text|grep -iv spot|awk '{print $1","$2","$3","$4","$5}' > omni.csv

#aws ec2 describe-instances \
#--query "Reservations[*].Instances[*].{PrivateIP:PrivateIpAddress,Type:InstanceType,Name:Tags[?Key=='Name']|[0].Value,Status:State.Name,LifeCycle:InstanceLifecycle }"  \
#--filters "Name=instance-state-name,Values=running" "Name=instance-type,Values='*'" \
#--output text|grep -iv spot|awk '{print $1","$2","$3","$4","$5}'

#aws ec2 describe-instances \
#--query "Reservations[*].Instances[*].{PublicIP:PublicIpAddress,Name:Tags[?Key=='Name']|[0].Value,Status:State.Name}" \
#--filters Name=instance-state-name

#aws ec2 describe-instances \
#--query "Reservations[*].Instances[*].{PublicIP:PublicIpAddress,PrivateIP:PrivateIpAddress,Name:Tags[?Key=='Name']|[0].Value,Type:InstanceType,Status:State.Name,VpcId:VpcId}" \
#--filters Name=instance-state-name,Values=running \
#--output table
