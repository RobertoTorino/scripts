#!/bin/sh

# find the configrule for tag compliance
TAGS=$(aws configservice describe-config-rules \
--config-rule-names \
--query 'ConfigRules[?ConfigRuleName!=`null`]|[?contains(ConfigRuleName, `beta-tagging`) == `true`].[ConfigRuleName]' --output text)

# check for non compliant resources and dump the results in a json file
aws configservice get-compliance-details-by-config-rule --no-cli-pager \
--config-rule-name $TAGS \
--query 'EvaluationResults[*].{ComplianceType:ComplianceType,resourceType:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceType,ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId,ResultRecordedTime:ResultRecordedTime,Annotation:Annotation}' \
--compliance-types NON_COMPLIANT \
--output json > ./non-compliance.json
