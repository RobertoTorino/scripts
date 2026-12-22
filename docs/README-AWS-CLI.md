# AWS CLI-V2 and Boto3 Command Reference

- **[AWS-CLI V2](https://awscli.amazonaws.com/v2/documentation/api/latest/index.html)**
- **[AWS-CLI V2 latest docs](https://docs.aws.amazon.com/cli/index.html)**

## put-public-access-block

#### Description

Creates or modifies the PublicAccessBlock configuration for an Amazon S3 bucket. To use this operation, you must have the s3:PutBucketPublicAccessBlock
permission. For more information about Amazon S3 permissions, see Specifying Permissions in a Policy.

[put-public-access-block](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/s3api/put-public-access-block.html)

## delete-public-access-block

#### Description

Removes the PublicAccessBlock configuration for an Amazon S3 bucket. To use this operation, you must have the s3:PutBucketPublicAccessBlock permission. For more
information about permissions, see Permissions Related to Bucket Subresource Operations and Managing Access Permissions to Your Amazon S3 Resources.

[delete-public-access-block](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/s3api/delete-public-access-block.html)

## get-public-access-block

#### Description

Retrieves the PublicAccessBlock configuration for an Amazon S3 bucket. To use this operation, you must have the s3:GetBucketPublicAccessBlock permission. For
more information about Amazon S3 permissions, see Specifying Permissions in a Policy .

[get-public-access-block](https://docs.aws.amazon.com/cli/latest/reference/s3api/get-public-access-block.html)

## put-bucket-encryption

https://awscli.amazonaws.com/v2/documentation/api/latest/reference/s3api/put-bucket-encryption.html

## describe-stack-resources

#### Description

Check if a resource is part of a cloudformation stack

`aws cloudformation describe-stack-resources --physical-resource-id "i-elasticbeanstalk-eu-west-1-978605098368"`

[describe-stack-resources](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/cloudformation/describe-stack-resource.html?highlight=describe%20stack%20resources)

https://awscli.amazonaws.com/v2/documentation/api/latest/reference/cloudformation/detect-stack-drift.html?highlight=detectstackdrift

Detect stack drift aws cloudformation detect-stack-drift \
--stack-name my-stack optional: --logical-resource-ids

## describe-stack-drift-detection-status

#### Description

Returns information about a stack drift detection operation. A stack drift detection operation detects whether a stack’s actual configuration differs, or has
drifted , from it’s expected configuration, as defined in the stack template and any values specified as template parameters. A stack is considered to have
drifted if one or more of its resources have drifted. For more information on stack and resource drift, see Detecting Unregulated Configuration Changes to
Stacks and Resources .

Use DetectStackDrift to initiate a stack drift detection operation. DetectStackDrift returns a StackDriftDetectionId you can use to monitor the progress of the
operation using DescribeStackDriftDetectionStatus . Once the drift detection operation has completed, use DescribeStackResourceDrifts to return drift
information about the stack and its resources.

aws cloudformation describe-stack-drift-detection-status \
--stack-drift-detection-id 1a229160-e4d9-xmpl-ab67-0a4f93df83d4

## describe-stack-drift-detection-status

#### Description

[describe-stack-drift-detection-status](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/cloudformation/describe-stack-drift-detection-status.html)

## describe-stack-resource-drifts

#### Description

[describe-stack-resource-drifts](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/cloudformation/describe-stack-resource-drifts.html)

## modify-instance-metadata-options

#### Description

Modify the instance metadata parameters on a running or stopped instance. When you modify the parameters on a stopped instance, they are applied when the
instance is started. When you modify the parameters on a running instance, the API responds with a state of “pending”. After the parameter modifications are
successfully applied to the instance, the state of the modifications changes from “pending” to “applied” in subsequent describe-instances API calls.

[modify-instance-metadata-options](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/ec2/modify-instance-metadata-options.html)

## aws s3 cp

#### Description

Recursively copying S3 objects to another bucket When passed with the parameter --recursive, the following cp command recursively copies all objects under a
specified bucket to another bucket

`aws s3 cp s3://mybucket/ s3://mybucket2/ --recursive`

`aws s3 cp s3://dpp-logs-978605098368-eu-west-1-cfn/ALB/oplage-non-prod-public-alb-cf/AWSLogs/978605098368/elasticloadbalancing/eu-west-1/2021/08/ s3://dpg-logs-978605098368-eu-west-1-cfn/ALB/oplage-non-prod-public-alb-cf/AWSLogs/978605098368/elasticloadbalancing/eu-west-1/2021/08/ --recursive`

[aws s3 cp](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/s3/cp.html)

If the destination folder does not exist, it will be created.

### Solution Outline Securityhub findings:

Check if the resource is part of a cloudformation template. aws cloudformation describe-stack-resources --physical-resource-id "resource-name"
check the drift status of the stack. aws cloudformation detect-stack-drift \
--stack-name my-stack

aws cloudformation describe-stack-drift-detection-status \
--stack-drift-detection-id "detection-id"
If driftstatus is drifted, check the resource that's drifted. *
aws cloudformation describe-stack-resource-drifts \
--stack-name my-stack

* Decide on wether to fix to drifted resources in the template or make a bugfix on the backlog and fix the sh finding for now with AWS CLI.

Find the repository in BitBucket to which the resource(s) belong. Create a new bugfix branch and fix the cloudformation template. Deploy to non-prod, if ok,
merge to master and deploy to prod (see als how to test). If there's no cloudformation template use AWS CLI-V2 or the AWS console to fix the issue (see above).

High Findings:
Overview High Findings

S3 Block Public Access setting should be enabled at the bucket-level (7) REMEDIATION.

AWS CLI V2:

aws s3api put-public-access-block \
--bucket "bucket-name" \
--public-access-block-configuration "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"
Cloudformation:

Properties:
BucketName: !Ref AWS::StackName PublicAccessBlockConfiguration:
BlockPublicAcls: true BlockPublicPolicy: true IgnorePublicAcls: true RestrictPublicBuckets: true Security groups should only allow unrestricted incoming traffic
for authorized ports (3). "This control checks whether the security groups allow unrestricted incoming traffic. The control fails if ports allow unrestricted
traffic on ports other than 80 and 443, which are default values for parameter authorizedTcpPorts." REMEDIATION

EC2 instances should use Instance Metadata Service Version 2 (IMDSv2) (15) REMEDIATION

AWS CLI V2:

aws ec2 modify-instance-metadata-options \
--instance-id i-1234567898abcdef0 \
--http-tokens required \
--http-endpoint enabled Cloudformation:

LaunchConfig:
Type: AWS::AutoScaling::LaunchConfiguration Properties:
MetadataOptions:
HttpEndpoint: enabled HttpTokens: required Ensure no security groups allow ingress from 0.0.0.0/0 to port 22 (2) REMEDIATION.

Perform the following steps for each security group associated with a VPC. 1.Open the Amazon VPC console at https://console.aws.amazon.com/vpc/. 2.In the left
pane, choose Security groups.Select a security group. 3.In the bottom section of the page, choose the Inbound Rules tab. 4.Choose Edit rules. 5.Identify the
rule that allows access through port 22 and then choose the X to remove it. 6.Choose Save rules.

Medium Findings:
Overview Medium Findings

S3 buckets should have server-side encryption enabled (4).

AWS CLI V2:

aws s3api put-bucket-encryption \
--bucket my-bucket \
--server-side-encryption-configuration '{"Rules": [{"ApplyServerSideEncryptionByDefault": {"SSEAlgorithm": "AES256"}}]}' Cloudformation:

BucketEncryption:
ServerSideEncryptionConfiguration:

- ServerSideEncryptionByDefault:
  SSEAlgorithm: 'AES256' S3 buckets should require requests to use Secure Socket Layer (12).

Cloudformation / Console:

BucketPolicy:
Type: 'AWS::S3::BucketPolicy' Properties:
Bucket: !Ref Bucket PolicyDocument:
Version: 2012-10-17 Statement:

- Sid: AllowSSLRequestsOnly Effect: Deny Principal: '*'
  Action: 's3:*'
  Resource: !Join ['', ['arn:aws:s3:::', !Ref Bucket, '/*']]
  Condition:
  Bool:
  'aws:SecureTransport': 'false' Ensure access keys are rotated every 90 days or less (11) REMEDIATION.

Ensure credentials unused for 90 days or greater are disabled (4) REMEDIATION.
