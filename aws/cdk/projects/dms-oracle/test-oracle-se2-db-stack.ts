import * as cdk from 'aws-cdk-lib';
import { aws_ec2, aws_secretsmanager, Duration, RemovalPolicy } from 'aws-cdk-lib';
import { Construct, IConstruct } from 'constructs';
import { InstanceClass, InstanceSize, InstanceType, ISecurityGroup, Peer, Port, SecurityGroup, Subnet, Vpc } from "aws-cdk-lib/aws-ec2";
import { HostedZone, RecordSet, RecordTarget, RecordType } from "aws-cdk-lib/aws-route53";
import { RetentionDays } from "aws-cdk-lib/aws-logs";
import { DatabaseInstance, DatabaseInstanceEngine, LicenseModel, OptionGroup, OracleEngineVersion, ParameterGroup, SubnetGroup } from "aws-cdk-lib/aws-rds";
import { BlockPublicAccess, Bucket, BucketEncryption, ObjectOwnership } from "aws-cdk-lib/aws-s3";
import { generateDatabaseCredentials } from "../bin/test-oracle-se2";
import { Alarm, ComparisonOperator, Metric, TreatMissingData } from 'aws-cdk-lib/aws-cloudwatch';
import { SnsAction } from "aws-cdk-lib/aws-cloudwatch-actions";
import { Topic } from "aws-cdk-lib/aws-sns";


export class OracleSe2DbStack extends cdk.Stack {
    public readonly se2SecGroup: ISecurityGroup

    constructor(scope: Construct, id: string, props?: cdk.StackProps) {
        super(scope, id, props);

        const engineVersion = OracleEngineVersion.VER_19_0_0_0_2025_01_R1;

        const importBucket = new Bucket(this, 'Se2importBucket', {
            bucketName: 'lvk-se2-import-bucket',
            autoDeleteObjects: true,
            removalPolicy: RemovalPolicy.DESTROY,
            encryption: BucketEncryption.S3_MANAGED,
            enforceSSL: true,
            blockPublicAccess: BlockPublicAccess.BLOCK_ALL,
            objectOwnership: ObjectOwnership.BUCKET_OWNER_ENFORCED,
            versioned: true,
            lifecycleRules: [{
                id: 'delete-incomplete-mpu',
                prefix: '',
                abortIncompleteMultipartUploadAfter: Duration.days(7),
                expiredObjectDeleteMarker: true
            }],
        });

        const exportBucket = new Bucket(this, 'Se2ExportBucket', {
            bucketName: 'lvk-se2-export-bucket',
            autoDeleteObjects: true,
            removalPolicy: RemovalPolicy.DESTROY,
            encryption: BucketEncryption.S3_MANAGED,
            enforceSSL: true,
            blockPublicAccess: BlockPublicAccess.BLOCK_ALL,
            objectOwnership: ObjectOwnership.BUCKET_OWNER_ENFORCED,
            versioned: true,
            lifecycleRules: [{
                id: 'delete-incomplete-mpu',
                prefix: '',
                abortIncompleteMultipartUploadAfter: Duration.days(7),
                expiredObjectDeleteMarker: true
            }],
        });

        const nonProdVpc = Vpc.fromLookup(this, 'NonProdVpc', {
            vpcId: 'vpc-000b5c1158fb4c251'
        });

        const subnetGroup = new SubnetGroup(this, 'SubnetGroup', {
            description: 'SubnetGroup for the Oracle SE2 DB',
            vpc: nonProdVpc,
            removalPolicy: RemovalPolicy.DESTROY,
            vpcSubnets: {
                subnets: [
                    Subnet.fromSubnetId(this, 'Subnet1', 'subnet-006113c948fbda3aa'), // eu-west-1a
                    Subnet.fromSubnetId(this, 'Subnet2', 'subnet-05ddb8934f62496d4'), // eu-west-1b
                ],
            },
        });

        const nonProdCidrBlock = '10.228.192.0/22';

        this.se2SecGroup = new SecurityGroup(this, 'Se2SecurityGroup', {
            description: 'SecurityGroup for the SE2 Oracle RDS',
            vpc: nonProdVpc,
            allowAllOutbound: true,
        });
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcp(1521), 'Inbound Rule for Oracle Forms Port 1521');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcp(3389), 'Allow Access from the Internal DPP Network Port 3389');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcp(4443), 'Allow Access from the Internal DPP Network Port 4443');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcp(5556), 'Inbound Admin Port 5556');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcp(7001), 'Inbound Admin Port 7001');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcp(7001), 'Allow Access from the Internal DPP Network Port 7001');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcp(7011), 'Inbound Admin Port 7011');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcp(7777), 'Allow Access from the Internal DPP Network Port 7777');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcp(7779), 'Allow Access from the Internal DPP Network Port 7779');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.udp(14021), 'COS Network Port 14021');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcpRange(9001, 9004), 'Internal Forms and Report Ports 9001-9004');
        this.se2SecGroup.addIngressRule(Peer.ipv4(nonProdCidrBlock), Port.tcpRange(9011, 9014), 'Internal Admin Ports 9011-9014');

        // Create admin user and password in secretsmanager
        const credentials = generateDatabaseCredentials(this, 'Administrator', 'oracle-se2-admin-user', 'The SE2 admin user for the Oracle SE2 test database');

        // Create DMS user and password in secretsmanager
        new aws_secretsmanager.Secret(this, 'OracleSe2Secret', {
            secretName: 'oracle-se2-dms-user',
            description: 'The SE2 DMS user for the Oracle SE2 test database',
            removalPolicy: RemovalPolicy.DESTROY,
            generateSecretString: {
                secretStringTemplate: JSON.stringify({username: 'dms_user'}),
                generateStringKey: 'password',
                passwordLength: 16,
                excludeNumbers: true,
                excludePunctuation: true,
                excludeCharacters: '"@/&#\\',
            },
        });

        const instanceIdentifier = 'test-oracle-se2-db';

        const databaseInstance = new DatabaseInstance(this, 'DatabaseInstance', {
            engine: DatabaseInstanceEngine.oracleSe2({version: engineVersion}),
            characterSetName: 'WE8ISO8859P1',
            instanceType: InstanceType.of(InstanceClass.M5, InstanceSize.LARGE),
            storageEncrypted: true,
            maxAllocatedStorage: 1000,
            instanceIdentifier,
            autoMinorVersionUpgrade: false,
            publiclyAccessible: false,
            licenseModel: LicenseModel.LICENSE_INCLUDED,
            databaseName: 'LVKNLSE2',
            credentials,
            vpc: nonProdVpc,
            subnetGroup,
            multiAz: false,
            allocatedStorage: 500,
            backupRetention: Duration.days(0),
            deletionProtection: false,
            port: 1521,
            cloudwatchLogsExports: [
                'trace',
                'audit',
                'alert',
                'listener',
            ],
            cloudwatchLogsRetention: RetentionDays.ONE_WEEK,
            securityGroups: [this.se2SecGroup],
            optionGroup: new OptionGroup(this, 'Se2OptionGroup', {
                description: 'OptionGroup for Oracle SE2',
                engine: DatabaseInstanceEngine.oracleSe2({version: engineVersion}),
                configurations: [
                    {
                        name: 'Timezone',
                        settings: {
                            TIME_ZONE: 'Europe/Amsterdam'
                        }
                    }
                ]
            }),
            s3ExportBuckets: [exportBucket],
            s3ImportBuckets: [importBucket],
            removalPolicy: RemovalPolicy.DESTROY,
            parameterGroup: new ParameterGroup(this, 'Oracle-SE2-Parameter-Group', {
                engine: DatabaseInstanceEngine.oracleSe2({version: engineVersion}),
                description: 'Custom Parameter Group for Oracle SE2',
                parameters: {
                    'sqlnetora.sqlnet.allowed_logon_version_client': '12',
                    'sqlnetora.sqlnet.allowed_logon_version_server': '12',
                }
            })
        });

        const hostedZone = HostedZone.fromHostedZoneAttributes(this, 'HostedZone', {
            hostedZoneId: 'Z031673934MKO7CCOAYTL',
            zoneName: 'lvk.dpgmedia.cloud.'
        });

        const cname = new RecordSet(this, 'DatabaseCname', {
            recordType: RecordType.CNAME,
            recordName: 'test-oracle-se2',
            zone: hostedZone,
            target: RecordTarget.fromValues(databaseInstance.dbInstanceEndpointAddress)
        });

        const topicArn = 'arn:aws:sns:eu-west-1:314842100699:LvkChatBotSnsTopic';
        const importedTopic = Topic.fromTopicArn(this, 'ImportedTopic', topicArn);

        const cpuAlarm = new Alarm(this, 'CPU-Alarm-Oracle-SE2-NL', {
            alarmDescription: 'Alarm to detect high CPU utilization to prevent high response times and time-outs',
            alarmName: 'ORACLE-SE2-NL-HIGH-CPU',
            metric: new Metric({
                period: Duration.minutes(1),
                namespace: 'AWS/RDS',
                statistic: 'Average',
                metricName: 'CPUUtilization',
                dimensionsMap: {
                    DBInstanceIdentifier: instanceIdentifier,
                },
                label: 'Detect high CPU usage',
            }),
            threshold: 90.0,
            datapointsToAlarm: 5,
            evaluationPeriods: 5,
            comparisonOperator: ComparisonOperator.GREATER_THAN_THRESHOLD,
            treatMissingData: TreatMissingData.NOT_BREACHING,
        });
        cpuAlarm.applyRemovalPolicy(RemovalPolicy.DESTROY);
        cpuAlarm.addAlarmAction(new SnsAction(importedTopic));

        // Alert on low storage space
        const storageSpaceAlarm = new Alarm(this, 'Low-Storage-Alarm-Oracle-SE2-NL', {
            alarmDescription: 'Alarm that watches for less then 90% available storage space to prevent downtime',
            alarmName: 'ORACLE-SE2-NL-LOW-STORAGE',
            metric: new Metric({
                period: Duration.minutes(1),
                namespace: 'AWS/RDS',
                statistic: 'Minimum',
                metricName: 'FreeStorageSpace',
                dimensionsMap: {
                    DBInstanceIdentifier: instanceIdentifier,
                },
                label: 'Detect low storage space',
            }),
            threshold: 50000000000,
            datapointsToAlarm: 5,
            evaluationPeriods: 5,
            comparisonOperator: ComparisonOperator.LESS_THAN_THRESHOLD,
            treatMissingData: TreatMissingData.NOT_BREACHING,
        });
        storageSpaceAlarm.applyRemovalPolicy(RemovalPolicy.DESTROY);
        storageSpaceAlarm.addAlarmAction(new SnsAction(importedTopic));

        // Output DNS name of the DB
        new cdk.CfnOutput(this, 'DatabaseCnameOutput', {
            value: cname.domainName,
            description: 'The CNAME Record for the SE2 Test Database'
        });

        // Suppress subnet warning and security group egress warning
        cdk.Aspects.of(this).add({
            visit(node: IConstruct) {
                cdk.Annotations.of(node).acknowledgeWarning('@aws-cdk/aws-ec2:noSubnetRouteTableId');
                if (node instanceof aws_ec2.SecurityGroup) {
                    cdk.Annotations.of(node).acknowledgeWarning('@aws-cdk/aws-ec2:ipv4IgnoreEgressRule');
                }
            },
        });
    }
}
