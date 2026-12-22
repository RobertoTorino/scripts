aws configservice get-compliance-details-by-config-rule --config-rule-name OrgConfigRule-dpg-custom-config-rule-edr-cf-j1rsqdkl --query "EvaluationResults[*].{ComplianceType:ComplianceType,resourceType:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceType,ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId,ResultRecordedTime:ResultRecordedTime}" --output table


