#!/bin/zsh

assume dpg-telephony-cf-284669853159
ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

echo patching
aws configservice get-compliance-details-by-config-rule \
--config-rule-name securityhub-ec2-managedinstance-patch-compliance-00ea467e \
--compliance-types NON_COMPLIANT \
--query 'EvaluationResults[*].{ComplianceType:ComplianceType,resourceType:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceType,ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId,ResultRecordedTime:ResultRecordedTime,Annotation:Annotation}' --output table

echo crowdstrike
aws configservice get-compliance-details-by-config-rule \
--config-rule-name OrgConfigRule-dpg-custom-config-rule-edr-cf-qioe1ysv \
--query "EvaluationResults[*].{ComplianceType:ComplianceType,resourceType:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceType,ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId,ResultRecordedTime:ResultRecordedTime}" --output table

echo ssm
aws configservice get-compliance-details-by-config-rule \
--config-rule-name securityhub-ec2-instance-managed-by-ssm-0fdbaa01 \
--compliance-types NON_COMPLIANT \
--query 'EvaluationResults[*].{ComplianceType:ComplianceType,resourceType:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceType,ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId,ResultRecordedTime:ResultRecordedTime,Annotation:Annotation}' --output table
