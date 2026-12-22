# CDK Examples

#### Stack Test
```typescript
import { App } from 'aws-cdk-lib';
import { Template } from 'aws-cdk-lib/assertions';
import { InstanceClass, InstanceSize, InstanceType } from 'aws-cdk-lib/aws-ec2';

test('test RDS Stack', () => {
    const app = new App();
    const rdsStack = new RdsStack(app, 'RdsStack', {
        terminationProtection: false,
        analyticsReporting: true,
        description: 'RDS Stack',
        dbProps: {
            deletionProtection: false,
            vpcId: '',
            dbSecretArn: 'arn:aws:secretsmanager:',
            multiAz: false,
            instanceType: InstanceType.of(InstanceClass.M5, InstanceSize.LARGE),
            allocatedStorage: 10,
            databaseName: 'DATABASE',
            monitoringInterval: 60,
        },
        env,
    });

    const template = Template.fromStack(RdsStack);
    template.resourceCountIs('AWS::RDS::DBInstance', 1);
    template.resourceCountIs('AWS::EC2::SecurityGroup', 2);
    template.resourceCountIs('AWS::RDS::DBSubnetGroup', 1);
    template.resourceCountIs('AWS::RDS::DBParameterGroup', 0);
    template.resourceCountIs('AWS::CloudWatch::Alarm', 1);
    template.hasResourceProperties('AWS::RDS::DBInstance', {
        'DBInstanceClass': 'db.m5.large',
        'AllocatedStorage': '10',
        'AutoMinorVersionUpgrade': true,
        'CopyTagsToSnapshot': true,
        'DBName': 'DATABASE',
        'DeletionProtection': false,
        'EnableCloudwatchLogsExports': [
            'trace',
            'audit',
            'alert',
            'listener'
        ],
        'Engine': 'oracle-ee',
        'LicenseModel': 'bring-your-own-license',
        'MonitoringInterval': 60,
        'MultiAZ': false,
        'Port': '1521',
        'PubliclyAccessible': false,
        'StorageEncrypted': true,
        'StorageType': 'gp2',
        'Tags': [
            {
                'Key': 'Stage',
                'Value': 'prod'
            },
            {
                'Key': 'Application',
                'Value': 'RDS'
            },
        ]
    });

    template.hasResourceProperties('AWS::EC2::SecurityGroup', {
        'GroupDescription': 'Securitygroup for the lvk-be oracle rds',
        'SecurityGroupEgress': [
            {
                'CidrIp': '0.0.0.0/0',
                'Description': 'Allow all outbound traffic by default',
                'IpProtocol': '-1'
            }
        ],
        'SecurityGroupIngress': [
            {
                'CidrIp': '000.00.0.0/16',
                'Description': 'Incoming rule for rds',
                'FromPort': 1521,
                'IpProtocol': 'tcp',
                'ToPort': 1521
            },
            {
                'CidrIp': '10.0.0.0/8',
                'Description': 'Incoming rule for rds',
                'FromPort': 1521,
                'IpProtocol': 'tcp',
                'ToPort': 1521
            }
        ],
    });
});
```

#### RDS Stack Test
```typescript


```

### CDK Node and Visit Pattern Example
```typescript
import { Annotations, IAspect, } from 'aws-cdk-lib';
import { CfnInstance, CfnLaunchTemplate } from 'aws-cdk-lib/aws-ec2';
import { IConstruct } from 'constructs';

// First part search and replace launchTemplateName for launch template resource.
// Second part search and replace Fn::GetAtt launchTemplateName for instance Fn::GetAtt reference.
export class LaunchTemplateRename implements IAspect {
    public visit (node: IConstruct): void {

        if (node instanceof CfnLaunchTemplate) {
            const resourceName = node.launchTemplateName;
            if (node.launchTemplateName?.includes('launchTemplateName')) {
                Annotations.of(node).addInfo(`
[Incorrect launchTemplateName ${resourceName} will be corrected.]                                                                       
                     `);
                node.addPropertyOverride('launchTemplateName', 'correct-launchTemplateName');
            }
        }

        if (node instanceof CfnInstance) {
            const resourceType = node.cfnResourceType;
            const imageId = node.imageId;
            if (node.imageId?.match('ami-id')) {
                Annotations.of(node).addInfo(`
[Incorrect launchTemplateName reference on resourceType ${resourceType} with imageId ${imageId} will be corrected.]
                     `);
                node.addPropertyOverride('LaunchTemplate.launchTemplateName', 'correct-launchTemplateName');
            }
        }
    }
}
```
