# AWS Security Hub

### Label

The severity value of the finding. The allowed values are the following.

INFORMATIONAL - No issue was found. LOW - The issue does not require action on its own. MEDIUM - The issue must be addressed but not urgently. HIGH - The issue
must be addressed as a priority. CRITICAL - The issue must be remediated immediately to avoid it escalating. If you provide Normalized and do not provide Label,
then Label is set automatically as follows.

0 - INFORMATIONAL 1–39 - LOW 40–69 - MEDIUM 70–89 - HIGH 90–100 - CRITICAL

WorkflowStatus The status of the investigation into a finding. Allowed values are the following. NEW - The initial state of a finding, before it is reviewed.
Security Hub also resets the workflow status from NOTIFIED or RESOLVED to NEW in the following cases:
The record state changes from ARCHIVED to ACTIVE . The compliance status changes from PASSED to either WARNING , FAILED , or NOT_AVAILABLE . NOTIFIED -
Indicates that the resource owner has been notified about the security issue. Used when the initial reviewer is not the resource owner, and needs intervention
from the resource owner. SUPPRESSED - The finding will not be reviewed again and will not be acted upon. RESOLVED - The finding was reviewed and remediated and
is now considered resolved.

Securityhub filter on resourcetype:
Resource Type = AwsS3Bucket

| Resource Types                     | Resource Types                   | Resource Types                      |
|------------------------------------|----------------------------------|-------------------------------------|
| `AwsApiGatewayRestApi`             | `AwsApiGatewayStage`             | `AwsApiGatewayV2Api`                |
| `AwsApiGatewayV2Stage`             | `AwsAutoScalingAutoScalingGroup` | `AwsAutoScalingLaunchConfiguration` |
| `AwsCertificateManagerCertificate` | `AwsCloudFrontDistribution`      | `AwsCloudTrailTrail`                |
| `AwsCodeBuildProject`              | `AwsDynamoDbTable`               | `AwsEc2Eip`                         |
| `AwsEc2Instance`                   | `AwsEc2NetworkAcl`               | `AwsEc2NetworkInterface`            |
| `AwsEc2SecurityGroup`              | `AwsEc2Subnet`                   | `AwsEc2Volume`                      |
| `AwsEc2Vpc`                        | `AwsEc2VpnConnection`            | `AwsEcrContainerImage`              |
| `AwsEcsCluster`                    | `AwsEcsService`                  | `AwsEcsTaskDefinition`              |
| `AwsElasticBeanstalkEnvironment`   | `AwsElasticSearchDomain`         | `AwsElbLoadBalancer`                |
| `AwsElbv2LoadBalancer`             | `AwsIamAccessKey`                | `AwsIamGroup`                       |
| `AwsIamPolicy`                     | `AwsIamRole`                     | `AwsIamUser`                        |
| `AwsKmsKey`                        | `AwsLambdaFunction`              | `AwsLambdaLayerVersion`             |
| `AwsRdsDbCluster`                  | `AwsRdsDbClusterSnapshot`        | `AwsRdsDbInstance`                  |
| `AwsRdsDbSnapshot`                 | `AwsRdsEventSubscription`        | `AwsRedshiftCluster`                |
| `AwsS3AccountPublicAccessBlock`    | `AwsS3Bucket`                    | `AwsS3Object`                       |
| `AwsSecretsManagerSecret`          | `AwsSnsTopic`                    | `AwsSqsQueue`                       |
| `AwsSsmPatchCompliance`            | `AwsWafWebAcl`                   |
