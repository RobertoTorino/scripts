#!/bin/sh
# tag your resource

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws configservice get-compliance-details-by-config-rule
--config-rule-name OrgConfigRule-dpg-custom-config-rule-tagging-cf-rwg2mxc3
--compliance-types NON_COMPLIANT
--query 'EvaluationResults[*].{ComplianceType:ComplianceType,resourceType:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceType,ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId,ResultRecordedTime:ResultRecordedTime,Annotation:Annotation}' --output table
