import * as cdk from 'aws-cdk-lib';
import { aws_cloudwatch, aws_iam, RemovalPolicy } from 'aws-cdk-lib';
import { Construct } from 'constructs';
import { Port, SecurityGroup, Vpc } from 'aws-cdk-lib/aws-ec2';
import { CfnEndpoint, CfnReplicationInstance, CfnReplicationSubnetGroup, CfnReplicationTask } from 'aws-cdk-lib/aws-dms';
import { Topic } from 'aws-cdk-lib/aws-sns';
import { SnsAction } from 'aws-cdk-lib/aws-cloudwatch-actions';


export class OracleSe2DmsStack extends cdk.Stack {
    constructor(scope: Construct, id: string, props?: cdk.StackProps) {
        super(scope, id, props);

        const dmsRole = new aws_iam.Role(this, 'DMSRole', {
            assumedBy: new aws_iam.ServicePrincipal('dms.amazonaws.com'),
            description: 'IAM Role for AWS DMS to manage resources',
        });

        // Allow DMS full access to its own resources
        dmsRole.addToPolicy(new aws_iam.PolicyStatement({
            effect: aws_iam.Effect.ALLOW,
            actions: ['dms:*'],
            resources: ['arn:aws:dms:eu-west-1:314842100699:*/*'],
        }));

        // Allow KMS permissions for listing and describing keys
        dmsRole.addToPolicy(new aws_iam.PolicyStatement({
            effect: aws_iam.Effect.ALLOW,
            actions: ['kms:ListAliases', 'kms:DescribeKey'],
            resources: ['*'],
        }));

        // Allow IAM role management permissions for DMS
        dmsRole.addToPolicy(new aws_iam.PolicyStatement({
            effect: aws_iam.Effect.ALLOW,
            actions: ['iam:GetRole', 'iam:PassRole', 'iam:CreateRole', 'iam:AttachRolePolicy'],
            resources: ['arn:aws:iam::314842100699:role/*'],
        }));

        // Allow necessary EC2 permissions
        dmsRole.addToPolicy(new aws_iam.PolicyStatement({
            effect: aws_iam.Effect.ALLOW,
            actions: [
                'ec2:DescribeVpcs',
                'ec2:DescribeInternetGateways',
                'ec2:DescribeAvailabilityZones',
                'ec2:DescribeSubnets',
                'ec2:DescribeSecurityGroups',
                'ec2:ModifyNetworkInterfaceAttribute',
                'ec2:CreateNetworkInterface',
                'ec2:DeleteNetworkInterface',
            ],
            resources: ['*'],
        }));

        // Allow CloudWatch permissions
        dmsRole.addToPolicy(new aws_iam.PolicyStatement({
            effect: aws_iam.Effect.ALLOW,
            actions: ['cloudwatch:Get*', 'cloudwatch:List*'],
            resources: ['*'],
        }));

        // Allow CloudWatch Logs permissions
        dmsRole.addToPolicy(new aws_iam.PolicyStatement({
            effect: aws_iam.Effect.ALLOW,
            actions: [
                'logs:DescribeLogGroups',
                'logs:DescribeLogStreams',
                'logs:FilterLogEvents',
                'logs:GetLogEvents',
            ],
            resources: ['*'],
        }));

        const nonProdVpc = Vpc.fromLookup(this, 'NonProdVpc', {
            vpcId: 'vpc-000b5c1158fb4c251'
        });

        const dmsSecurityGroup = new SecurityGroup(this, 'DmsSecurityGroup', {
            securityGroupName: 'test-oracle-se2-dms',
            vpc: nonProdVpc,
            description: 'Security group for AWS DMS Replication Instance',
            allowAllOutbound: true,
        });
        dmsSecurityGroup.addIngressRule(dmsSecurityGroup, Port.tcp(1521), 'Allow Oracle DB Connection');
        dmsSecurityGroup.applyRemovalPolicy(RemovalPolicy.DESTROY)

        // Define the replication subnet group
        const replicationSubnetGroup = new CfnReplicationSubnetGroup(this, 'DmsReplicationSubnetGroup', {
            replicationSubnetGroupIdentifier: 'dms-replication-subnet-group',
            replicationSubnetGroupDescription: 'Subnet group for DMS replication instance',
            subnetIds: [
                'subnet-006113c948fbda3aa',
                'subnet-05ddb8934f62496d4',
            ],
        });

        // Create the DMS Replication Instance
        const replicationInstance = new CfnReplicationInstance(this, 'DmsReplicationInstance', {
            replicationInstanceClass: 'dms.r5.large',
            replicationInstanceIdentifier: 'DMS-SE2-INSTANCE',
            allocatedStorage: 500,
            replicationSubnetGroupIdentifier: replicationSubnetGroup.replicationSubnetGroupIdentifier,
            vpcSecurityGroupIds: [dmsSecurityGroup.securityGroupId],
            multiAz: true,
            publiclyAccessible: false,
            autoMinorVersionUpgrade: false,
        });

        // Source Database Endpoint (Oracle EE)
        const sourceEndpoint = new CfnEndpoint(this, 'SourceEndpoint', {
            endpointIdentifier: 'source-oracle-ee',
            endpointType: 'source',
            engineName: 'oracle',
            databaseName: 'LVKNLP',
            port: 1521,
            oracleSettings: {
                secretsManagerAccessRoleArn: 'arn:aws:aws_iam::314842100699:role/dms-vpc-role',
                secretsManagerSecretId: 'oracle-se2-dms-user',
            },
            extraConnectionAttributes: 'addSupplementalLogging=true',
        });

        // Target Database Endpoint (Oracle SE2)
        const oracleSeTargetEndpoint = new CfnEndpoint(this, 'OracleSeTargetEndpoint', {
            endpointIdentifier: 'target-oracle-se2',
            endpointType: 'target',
            engineName: 'oracle',
            databaseName: 'LVKNLSE2',
            port: 1521,
            oracleSettings: {
                secretsManagerAccessRoleArn: 'arn:aws:aws_iam::314842100699:role/dms-vpc-role',
                secretsManagerSecretId: 'oracle-se2-admin-user',
            },
            extraConnectionAttributes: 'addSupplementalLogging=true',
        });

        new CfnReplicationTask(this, 'DmsReplicationTask', {
            replicationTaskIdentifier: 'full-load-migration',
            migrationType: 'full-load',
            sourceEndpointArn: sourceEndpoint.ref,
            targetEndpointArn: oracleSeTargetEndpoint.ref,
            replicationInstanceArn: replicationInstance.ref,
            replicationTaskSettings: JSON.stringify({
                ValidationSettings: {
                    EnableValidation: false,
                },
                TargetMetadata: {
                    TargetSchema: '',
                    SupportLobs: true,
                    FullLobMode: true
                },
                Logging: {
                    EnableLogging: true,
                    EnableLogContext: false,
                }
            }),
            tableMappings: JSON.stringify({
                rules: [
                    {
                        'rule-type': 'selection',
                        'rule-id': '1',
                        'rule-name': '1',
                        'object-locator': { 'schema-name': '%', 'table-name': '%' },
                        'rule-action': 'include'
                    }
                ]
            }),
        });

        const topicArn = 'arn:aws:sns:eu-west-1:314842100699:LvkChatBotSnsTopic';
        const importedTopic = Topic.fromTopicArn(this, 'ImportedTopic', topicArn);

        const replicationLagAlarm = new aws_cloudwatch.Alarm(this, 'ReplicationLagAlarm', {
            metric: new aws_cloudwatch.Metric({
                namespace: 'AWS/DMS',
                metricName: 'ReplicationLag',
                dimensionsMap: {
                    ReplicationInstanceIdentifier: replicationInstance.ref,
                },
                statistic: 'Average',
                period: cdk.Duration.minutes(5),
            }),
            threshold: 60,
            evaluationPeriods: 2,
            comparisonOperator: aws_cloudwatch.ComparisonOperator.GREATER_THAN_OR_EQUAL_TO_THRESHOLD,
            alarmDescription: 'Alarm if replication lag exceeds 60 seconds',
            actionsEnabled: true,
        });
        replicationLagAlarm.applyRemovalPolicy(RemovalPolicy.DESTROY);
        replicationLagAlarm.addAlarmAction(new SnsAction(importedTopic));

        const replicationTaskStateAlarm = new aws_cloudwatch.Alarm(this, 'ReplicationTaskStateAlarm', {
            metric: new aws_cloudwatch.Metric({
                namespace: 'AWS/DMS',
                metricName: 'ReplicationTaskState',
                dimensionsMap: {
                    ReplicationInstanceIdentifier: replicationInstance.ref,
                },
                statistic: 'max',
                period: cdk.Duration.minutes(5),
            }),
            threshold: 2,
            evaluationPeriods: 2,
            comparisonOperator: aws_cloudwatch.ComparisonOperator.GREATER_THAN_OR_EQUAL_TO_THRESHOLD,
            alarmDescription: 'Alarm if replication task state is exceeding the threshold',
            actionsEnabled: true,
        });
        replicationTaskStateAlarm.applyRemovalPolicy(RemovalPolicy.DESTROY);
        replicationTaskStateAlarm.addAlarmAction(new SnsAction(importedTopic));

        const replicationInstanceErrorAlarm = new aws_cloudwatch.Alarm(this, 'ReplicationInstanceErrorAlarm', {
            metric: new aws_cloudwatch.Metric({
                namespace: 'AWS/DMS',
                metricName: 'ReplicationInstanceError',
                dimensionsMap: {
                    ReplicationInstanceIdentifier: replicationInstance.ref,
                },
                statistic: 'Average',
                period: cdk.Duration.minutes(5),
            }),
            threshold: 1,
            evaluationPeriods: 2,
            comparisonOperator: aws_cloudwatch.ComparisonOperator.GREATER_THAN_OR_EQUAL_TO_THRESHOLD,
            alarmDescription: 'Alarm if replication instance has errors',
            actionsEnabled: true,
        });
        replicationInstanceErrorAlarm.applyRemovalPolicy(RemovalPolicy.DESTROY);
        replicationInstanceErrorAlarm.addAlarmAction(new SnsAction(importedTopic));

        const replicationThroughputAlarm = new aws_cloudwatch.Alarm(this, 'ReplicationThroughputAlarm', {
            metric: new aws_cloudwatch.Metric({
                namespace: 'AWS/DMS',
                metricName: 'Throughput',
                dimensionsMap: {
                    ReplicationInstanceIdentifier: replicationInstance.ref,
                },
                statistic: 'Average',
                period: cdk.Duration.minutes(5),
            }),
            threshold: 100,
            evaluationPeriods: 2,
            comparisonOperator: aws_cloudwatch.ComparisonOperator.GREATER_THAN_OR_EQUAL_TO_THRESHOLD,
            alarmDescription: 'Alarm if replication throughput is too slow',
            actionsEnabled: true,
        });
        replicationThroughputAlarm.applyRemovalPolicy(RemovalPolicy.DESTROY);
        replicationThroughputAlarm.addAlarmAction(new SnsAction(importedTopic));
    }
}
