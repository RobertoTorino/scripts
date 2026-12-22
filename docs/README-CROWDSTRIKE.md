![cdk-project: Cest](https://img.shields.io/badge/CSA--CEST-INSTALLATION--INSTRUCTIONS-blue?style=for-the-badge)

---
# Crowdstrike example for CDK

**This example contains:**

- Crowdstrike installation on EC2.
- SSM manager installation on EC2.
- Tags on EC2 for auto-patching.
- Enable IMDSV2 on EC2.


```typescript
import * as cdk from 'aws-cdk-lib';
import {aws_ec2, aws_iam, Duration, Fn, Stack, StackProps} from 'aws-cdk-lib';
import {Effect} from 'aws-cdk-lib/aws-iam';
import {
    InstanceClass,
    InstanceSize,
    InstanceType,
    MachineImage,
    OperatingSystemType,
    UserData,
} from 'aws-cdk-lib/aws-ec2';
import {
    AutoScalingGroup,
    BlockDeviceVolume,
    EbsDeviceVolumeType,
    HealthCheck,
    Monitoring
} from 'aws-cdk-lib/aws-autoscaling';
import {Construct} from 'constructs';
import {applicationName} from '../lib-variables/exported-variables';


export class CrowdstrikeStack extends Stack {

    constructor(scope: Construct, id: string, props: StackProps) {
        super(scope, id, props);

        const prefix = 'prod';
        const vpcId = 'vpcId';
        const squadName = 'csa';
        const ec2Role = new aws_iam.Role(this, 'ec2-role', {
            roleName: 'ec2-role',
            assumedBy: new aws_iam.ServicePrincipal('ec2.amazonaws.com')
        });
        ec2Role.addManagedPolicy(aws_iam.ManagedPolicy.fromAwsManagedPolicyName('AmazonSSMManagedInstanceCore'));

        ec2Role.addToPolicy(new aws_iam.PolicyStatement({
            effect: Effect.ALLOW,
            actions: [
                's3:ListBucket',
                's3:GetObject',
            ],
            resources: [
                'arn:aws:s3:::cs-falcon-installers-repository-prod-034859948244-cf',
                'arn:aws:s3:::cs-falcon-installers-repository-prod-034859948244-cf/*'
            ]
        }));

        // optional
        new aws_iam.CfnInstanceProfile(this, 'cfn-instance-profile', {
            instanceProfileName: 'instance-profile',
            roles: ['ec2Role'],
            path: '/',
        });

        const vpc = aws_ec2.Vpc.fromLookup(this, 'vpc-reference', {
            vpcId: vpcId,
        });
        cdk.Tags.of(vpc).add('cnca', applicationName);
        cdk.Tags.of(vpc).add('stage', prefix);
        cdk.Tags.of(vpc).add('squad', squadName);

        const userData = UserData.forLinux();

        userData.addCommands(
            `#!/bin/bash
                 sudo yum install -y https://s3.eu-west-1.amazonaws.com/amazon-ssm-eu-west-1/latest/linux_amd64/amazon-ssm-agent.rpm
                 sudo systemctl enable amazon-ssm-agent
                 sudo systemctl start amazon-ssm-agent
                 apt-get update -y 
                 apt-get install -y git awscli ec2-instance-connect 
                 source quickstart-cfn-tools.source 
                 sudo yum update -y 
                 sudo amazon-linux-extras install nginx1
                 sleep 10s
                 
                 sudo su
                 aws s3 cp s3://cs-falcon-installers-repository-prod-034859948244-cf/linux/amazon-linux/2/falcon-sensor-latest-amzn2.x86_64.rpm /home/ec2-user
                 yum install /home/ec2-user/falcon-sensor-latest-amzn2.x86_64.rpm -y
                 /opt/CrowdStrike/falconctl -s --cid="<YOUR_CROWDSTRIKE_CID>" --tags=mutable
                 /opt/CrowdStrike/falconctl -g --cid --tags 
                 systemctl start falcon-sensor 
                 systemctl status falcon-sensor
                 rm -rf /home/ec2-user/falcon-sensor-latest-amzn2.x86_64.rpm`
        );
        Fn.base64(userData.render());

        const goldenImage = MachineImage.fromSsmParameter('/aws/service/ami-amazon-linux-latest/amzn2-ami-hvm-x86_64-gp2', {
            os: OperatingSystemType.LINUX,
            cachedInContext: false,
            userData: userData,
        });

        const autoscalingGroup = new AutoScalingGroup(this, 'autoScalingGroup', {
            vpc: vpc,
            vpcSubnets: {subnets: vpc.isolatedSubnets},
            autoScalingGroupName: 'name',
            instanceType: InstanceType.of(InstanceClass.T3, InstanceSize.MEDIUM),
            machineImage: goldenImage,          // get the latest Amazon Linux image
            minCapacity: 1,
            maxCapacity: 1,
            healthCheck: HealthCheck.elb({
                grace: Duration.minutes(5)
            }),
            requireImdsv2: true,
            instanceMonitoring: Monitoring.DETAILED,
            userData: userData,
            blockDevices: [
                {
                    deviceName: '/dev/xvda',
                    volume: BlockDeviceVolume.ebs(
                        8,
                        {
                            volumeType: EbsDeviceVolumeType.GP2,
                            encrypted: true
                        }
                    )
                }
            ],
            role: ec2Role,
            allowAllOutbound: true,
        });
        cdk.Tags.of(autoscalingGroup).add('AutoPatchWindow', 'saturday-reboot');
    }
}
```

# Crowdstrike example for Cloudformation

**This example contains:**

- Crowdstrike installation on EC2.
- SSM manager installation on EC2.
- Tags on EC2 for auto-patching.
- Enable IMDSV2 on EC2.

```yaml

AWSTemplateFormatVersion: '2010-09-09'
Description: 'Description'

Parameters:
  EnvironmentType:
    Description: Type prod or nonprod
    Type: String
    Default: non-prod
    AllowedValues:
      - prod
      - non-prod
  AmazonLinuxAmi:
    Type: AWS::SSM::Parameter::Value<AWS::EC2::Image::Id>
    Description: "Specifies the AMI to be used for container instances."
    Default: /aws/service/ami-amazon-linux-latest/amzn2-ami-hvm-x86_64-gp2
  FileNginxConf:
    Description: source for nginx.conf
    NoEcho: true
    Type: String

Resources:
  InstanceProfile:
    Type: AWS::IAM::InstanceProfile
    Properties:
      Path: /
      Roles:
        - !Ref InstanceProfileRole

  InstanceProfileRole:
    Type: AWS::IAM::Role
    Properties:
      AssumeRolePolicyDocument:
        Version: 2012-10-17
        Statement:
          - Effect: Allow
            Principal:
              Service:
                - ec2.amazonaws.com
            Action:
              - sts:AssumeRole
      ManagedPolicyArns:
        - arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore

  InstanceProfilePolicy:
    Type: AWS::IAM::Policy
    Properties:
      PolicyDocument:
        Version: "2012-10-17"
        Statement:
          - Effect: Allow
            Action:
              - 's3:ListBucket'
            Resource: 'arn:aws:s3:::cs-falcon-installers-repository-prod-034859948244-cf'
          - Effect: Allow
            Action:
              - 's3:GetObject'
            Resource: 'arn:aws:s3:::cs-falcon-installers-repository-prod-034859948244-cf/*'
      PolicyName: "AllowToCrowdStrikeS3"
      Roles:
        - !Ref InstanceProfileRole

  AutoScalingLaunchConfiguration:
    Type: 'AWS::AutoScaling::LaunchConfiguration'
    Properties:
      MetadataOptions:
        HttpTokens: required
        HttpEndpoint: enabled
      InstanceMonitoring: true
      IamInstanceProfile: !Ref InstanceProfile
      KeyName: oplageKey
      ImageId: !Ref AmazonLinuxAmi

      UserData:
        Fn::Base64:
          Fn::Sub:
            - |
              #!/bin/bash
              yum -y update

              sudo yum install -y https://s3.eu-west-1.amazonaws.com/amazon-ssm-eu-west-1/latest/linux_amd64/amazon-ssm-agent.rpm
              sudo systemctl enable amazon-ssm-agent
              sudo systemctl start amazon-ssm-agent
              apt-get update -y
              apt-get install -y git awscli ec2-instance-connect
              source quickstart-cfn-tools.source

              sudo su
              aws s3 cp s3://cs-falcon-installers-repository-prod-034859948244-cf/linux/amazon-linux/2/falcon-sensor-latest-amzn2.x86_64.rpm /home/ec2-user
              yum install /home/ec2-user/falcon-sensor-latest-amzn2.x86_64.rpm -y
              /opt/CrowdStrike/falconctl -s --cid="<YOUR_CROWDSTRIKE_CID>" --tags=mutable
              /opt/CrowdStrike/falconctl -g --cid --tags 
              systemctl start falcon-sensor 
              systemctl status falcon-sensor
              rm -rf /home/ec2-user/falcon-sensor-latest-amzn2.x86_64.rpm
            }

  AutoScalingAutoScalingGroup:
    Type: AWS::AutoScaling::AutoScalingGroup
    Properties:
      LaunchConfigurationName: !Ref AutoScalingLaunchConfiguration
      HealthCheckType: ELB
      HealthCheckGracePeriod: 300
      Tags:
        - Key: AutoPatchWindow
          PropagateAtLaunch: true
          Value: saturday-reboot
    UpdatePolicy:
      AutoScalingReplacingUpdate:
        WillReplace: true
```

## Another option for the userdata:

```yaml
      UserData:
        Fn::Base64:
          Fn::Sub:
          - |
            #!/bin/bash
            yum -y update
            
            sudo yum install -y https://s3.eu-west-1.amazonaws.com/amazon-ssm-eu-west-1/latest/linux_amd64/amazon-ssm-agent.rpm
            sudo systemctl enable amazon-ssm-agent
            sudo systemctl start amazon-ssm-agent
            apt-get update -y 
            apt-get install -y git awscli ec2-instance-connect 
            source quickstart-cfn-tools.source 
            
            sudo aws s3api get-object --bucket arn:aws:s3:::cs-falcon-installers-repository-prod-034859948244-cf --key linux/amazon-linux/2/falcon-sensor-latest-amzn2.x86_64.rpm > /opt/falcon-sensor-latest-amzn2.x86_64.rpm
            sudo yum install falcon-sensor-latest-amzn2.x86_64.rpm
            sudo /opt/CrowdStrike/falconctl -s --cid="<YOUR_CROWDSTRIKE_CID>" --tags="mutable"
            sudo /opt/CrowdStrike/falconctl -g --cid --tags 
            sudo systemctl start falcon-sensor 
            systemctl status falcon-sensor
```
