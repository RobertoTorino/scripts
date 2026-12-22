# CDK CloudWatch DashBoard Example

```typescript
import {
    aws_cloudwatch, aws_config, aws_logs, aws_sns, aws_sns_subscriptions, aws_sqs, CfnOutput, Duration, RemovalPolicy,
    Stack, StackProps,
} from 'aws-cdk-lib';
import { LoggingLevel, SlackChannelConfiguration, } from 'aws-cdk-lib/aws-chatbot';
import {
    ComparisonOperator, Dashboard, GraphWidget, GraphWidgetView, LegendPosition, LogQueryWidget, Metric, PeriodOverride,
    SingleValueWidget, TextWidget, TreatMissingData, Unit,
} from 'aws-cdk-lib/aws-cloudwatch';
import { Rule } from 'aws-cdk-lib/aws-events';
import { CloudWatchLogGroup, SnsTopic } from 'aws-cdk-lib/aws-events-targets';
import { ILogGroup, RetentionDays } from 'aws-cdk-lib/aws-logs';
import { QueueEncryption } from 'aws-cdk-lib/aws-sqs';
import { Construct } from 'constructs';

export class DashboardStack extends Stack {
    private readonly dashBoardLogGroup: ILogGroup;

    constructor (scope: Construct, id: string, props?: StackProps) {
        super(scope, id, props);

        // // instance ID from SSM
        // const instanceId = StringParameter.fromStringParameterAttributes(this, 'instance`, {
        //     parameterName: `/${Environment}/${application}/-instance`,
        //   }).stringValue;

        //instance names
        const instanceName: string = 'Instance';

        const BackupVaultName: string = 'BackupVault';

        const dashboard = new Dashboard(this, 'dashboard', {
            dashboardName: '000000000',
            start: '-PT24H',
            periodOverride: PeriodOverride.AUTO,
        });

        this.dashBoardLogGroup = new aws_logs.LogGroup(this, 'DashBoardLogGroup', {
            logGroupName: '/aws/prod/app',
            retention: RetentionDays.THREE_MONTHS,
            removalPolicy: RemovalPolicy.DESTROY,
        });

        const cloudwatchDashboardUrl =
            'https://eu-west-1.console.aws.amazon.com/cloudwatch/home?region=eu-west-1#dashboards:name=Dasboard';
        new CfnOutput(this, 'DashboardOutput', {
            value: cloudwatchDashboardUrl,
        });

        const slackWorkspaceId = '';
        const slackChannelId = '';
        const chatBotSubscriptionEndpoint =
            'https://global.sns-api.chatbot.amazonaws.com';
        const awsAccountStatusSlackChannelId = '';

        const topicArn = 'arn:aws:sns:eu-west-1:';
        const chatbotKmsKey = 'arn:aws:kms:eu-west-1:';

        const consoleSignInRule = 'detect-aws-console-sign-in';
        const cloudFormationDriftRule = 'detect-cloudformation-drift';
        const securityHubCriticalFindingsRule = 'detect-critical-findings';
        const ec2InstanceStateRule = 'detect-ec2-instance-state-change';
        const securityHubHighFindingsRule = 'detect-high-securityhub-findings';
        const securityHubMediumFindingsRule = 'detect-medium-securityhub-findings';
        const trustedAdvisorAlertsRule = 'detect-trusted-advisor-alerts';
        const insightsAlertsRule = 'detect-insight-results';

        const chatBotDeadLetterQueue = new aws_sqs.Queue(
            this,
            'ChatBotDeadLetterQueue',
            {
                encryption: QueueEncryption.KMS_MANAGED,
                removalPolicy: RemovalPolicy.DESTROY,
                visibilityTimeout: Duration.seconds(60),
                retentionPeriod: Duration.days(14),
            },
        );

        const chatBotQueue = new aws_sqs.Queue(this, 'ChatBotQueue', {
            encryption: QueueEncryption.KMS_MANAGED,
            removalPolicy: RemovalPolicy.DESTROY,
            visibilityTimeout: Duration.seconds(60),
            retentionPeriod: Duration.days(14),
            deadLetterQueue: {
                maxReceiveCount: 6,
                queue: chatBotDeadLetterQueue,
            },
        });

        const chatbotSnsTopic = new aws_sns.Topic(this, 'ChatbotSnsTopic');
        chatbotSnsTopic.addSubscription(
            new aws_sns_subscriptions.UrlSubscription(chatBotSubscriptionEndpoint, {
                deadLetterQueue: chatBotQueue,
            }),
        );

        const chatBotSnsMetric = chatbotSnsTopic.metric(
            'NumberOfNotificationsFailed',
            {
                dimensionsMap: {
                    topicArn,
                },
                period: Duration.minutes(10),
                label: 'chatBotSnsNotifications',
                statistic: 'sum',
            },
        );

        const buildChatBotSnsAlarmWidget = new aws_cloudwatch.AlarmWidget({
            title: 'FailedSnsMessages',
            height: 3,
            alarm: chatBotSnsMetric.createAlarm(this, 'ChatBotSnsAlarm', {
                alarmDescription: 'NumberOfNotificationsFailed',
                alarmName: 'ChatBotSnsAlarm',
                threshold: 5,
                evaluationPeriods: 3,
                treatMissingData: TreatMissingData.NOT_BREACHING,
                actionsEnabled: true,
                comparisonOperator:
                ComparisonOperator.GREATER_THAN_OR_EQUAL_TO_THRESHOLD,
            }),
        });

        const slackConfig = new SlackChannelConfiguration(this, 'SlackConfig', {
            slackChannelConfigurationName: 'SlackConfig',
            slackWorkspaceId: slackWorkspaceId,
            slackChannelId: slackChannelId,
            logRetention: RetentionDays.THREE_MONTHS,
            loggingLevel: LoggingLevel.ERROR,
            notificationTopics: [ chatbotSnsTopic ],
        });
        slackConfig.applyRemovalPolicy(RemovalPolicy.DESTROY);

        // const slackConfig = SlackChannelConfiguration.fromSlackChannelConfigurationArn(this, 'SlackConfig', 'arn:aws:chatbot::');
        // slackConfig.addNotificationTopic

        // const slackConfig = new SlackChannelConfiguration(this, 'SlackConfig', {
        //     slackChannelConfigurationName: 'SlackConfig',
        //     slackWorkspaceId: slackWorkspaceId,
        //     slackChannelId: awsAccountStatusSlackChannelId,
        //     logRetention: RetentionDays.THREE_MONTHS,
        //     loggingLevel: LoggingLevel.ERROR,
        //     notificationTopics: [chatbotSnsTopic]
        // });
        //slackConfig.applyRemovalPolicy(RemovalPolicy.DESTROY);

        const chatBotQueueMetric = chatBotQueue.metric(
            'ApproximateNumberOfMessagesVisible',
            {
                dimensionsMap: { QueueName: chatBotQueue.queueName.toString() },
                period: Duration.minutes(10),
                label: 'chatBotSqsMessages',
                statistic: 'sum',
            },
        );

        const buildChatBotQueueAlarmWidget = new aws_cloudwatch.AlarmWidget({
            title: 'ErrorMessagesInQueue',
            height: 3,
            alarm: chatBotQueueMetric.createAlarm(this, 'ChatBotQueueAlarm', {
                alarmDescription: 'ApproximateNumberOfMessagesVisible',
                alarmName: 'ChatBotQueueAlarm',
                threshold: 5,
                evaluationPeriods: 3,
                treatMissingData: TreatMissingData.NOT_BREACHING,
                actionsEnabled: true,
                comparisonOperator:
                ComparisonOperator.GREATER_THAN_OR_EQUAL_TO_THRESHOLD,
            }),
        });

        const numberOfMessagesVisibleMetric = new aws_cloudwatch.Metric({
            namespace: 'AWS/SQS',
            metricName: 'ApproximateNumberOfMessagesVisible',
            dimensionsMap: { QueueName: chatBotQueue.queueName },
        });

        const genericQueuesAlarm = numberOfMessagesVisibleMetric.createAlarm(
            this,
            'Alarm',
            {
                threshold: 5,
                evaluationPeriods: 3,
                datapointsToAlarm: 2,
            },
        );

        const rdsFreeMemoryAlarm = new aws_cloudwatch.Alarm(
            this,
            'rdsFreeMemoryAlarm',
            {
                metric: this.buildRdsMetric(
                    'AWS/RDS',
                    'FreeMemory',
                    'FreeMemory',
                    'prod',
                    'MyRds',
                    'avg',
                    Duration.minutes(5),
                ),
                evaluationPeriods: 3,
                threshold: 75,
                datapointsToAlarm: 2,
                treatMissingData: TreatMissingData.NOT_BREACHING,
                alarmDescription: 'The amount of available random access memory',
                comparisonOperator: ComparisonOperator.LESS_THAN_THRESHOLD,
            },
        );

        const rdsReadLatencyAlarm = new aws_cloudwatch.Alarm(
            this,
            'rdsReadLatencyAlarm',
            {
                metric: this.buildRdsMetric(
                    'AWS/RDS',
                    'ReadLatency',
                    'ReadLatency',
                    'prod',
                    'MyRds',
                    'avg',
                    Duration.minutes(5),
                ),
                evaluationPeriods: 3,
                threshold: 5,
                datapointsToAlarm: 2,
                treatMissingData: TreatMissingData.NOT_BREACHING,
                alarmDescription:
                    'The average amount of time taken per disk I/O operation',
                comparisonOperator:
                ComparisonOperator.GREATER_THAN_OR_EQUAL_TO_THRESHOLD,
            },
        );

        dashboard.addWidgets(this.buildTextWidget());
        dashboard.addWidgets(
            new aws_cloudwatch.AlarmWidget({
                title: 'FreeMemoryPercentage',
                height: 3,
                alarm: rdsFreeMemoryAlarm,
            }),
            new aws_cloudwatch.AlarmWidget({
                title: ' RDS ReadLatency',
                height: 3,
                alarm: rdsReadLatencyAlarm,
            }),
            buildChatBotQueueAlarmWidget,
            buildChatBotSnsAlarmWidget,
            new aws_cloudwatch.AlarmWidget({
                title: 'MessagesInQueue',
                height: 3,
                alarm: genericQueuesAlarm,
            }),
        );

        dashboard.addWidgets(
            new aws_cloudwatch.GraphWidget({
                title: '-network-out',
                view: GraphWidgetView.TIME_SERIES,
                stacked: false,
                height: 4,
                width: 24,
                legendPosition: LegendPosition.RIGHT,
                left: [
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkOut',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkOut',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkOut',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkOut',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                ],
            }),
        );
        dashboard.addWidgets(
            new aws_cloudwatch.GraphWidget({
                title: '-network-in',
                view: GraphWidgetView.TIME_SERIES,
                legendPosition: LegendPosition.RIGHT,
                stacked: false,
                height: 4,
                width: 24,
                right: [
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkIn',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkIn',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkIn',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkIn',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                ],
            }),
        );

        dashboard.addWidgets(
            new aws_cloudwatch.GraphWidget({
                title: 'non--network-out',
                view: GraphWidgetView.TIME_SERIES,
                legendPosition: LegendPosition.RIGHT,
                stacked: false,
                height: 4,
                width: 24,
                left: [
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkOut',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkOut',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkOut',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkOut',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                ],
            }),
        );
        dashboard.addWidgets(
            new aws_cloudwatch.GraphWidget({
                title: 'non--network-in',
                view: GraphWidgetView.TIME_SERIES,
                legendPosition: LegendPosition.RIGHT,
                stacked: false,
                height: 4,
                width: 24,
                right: [
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkIn',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkIn',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkIn',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                    new aws_cloudwatch.Metric({
                        label: instanceName,
                        namespace: 'AWS/EC2',
                        metricName: 'NetworkIn',
                        region: 'eu-west-1',
                        account: '00000000',
                        statistic: 'sum',
                        unit: Unit.BYTES,
                        period: Duration.minutes(5),
                        dimensionsMap: { InstanceId: 'instanceId' },
                    }),
                ],
            }),
        );

        const statusCheckFailedMetric = new aws_cloudwatch.Metric({
            namespace: 'AWS/EC2',
            metricName: 'StatusCheckFailed',
            statistic: 'sum',
            label: instanceName,
            dimensionsMap: { InstanceId: 'instanceId' },
        });
        const statusCheckFailedLinuxMetric = new aws_cloudwatch.Metric({
            namespace: 'AWS/EC2',
            metricName: 'StatusCheckFailed',
            statistic: 'sum',
            label: instanceName,
            dimensionsMap: { InstanceId: 'instanceId' },
        });

        const detectAwsConsoleSignIn = new aws_cloudwatch.Metric({
            namespace: 'AWS/Events',
            metricName: 'TriggeredRules',
            statistic: 'sum',
            label: 'detectAwsConsoleSignIn',
            dimensionsMap: { RuleName: consoleSignInRule },
        });
        const detectCloudFormationDrift = new aws_cloudwatch.Metric({
            namespace: 'AWS/Events',
            metricName: 'TriggeredRules',
            statistic: 'sum',
            label: 'detectCloudFormationDrift',
            dimensionsMap: { RuleName: cloudFormationDriftRule },
        });
        const detectCriticalFindings = new aws_cloudwatch.Metric({
            namespace: 'AWS/Events',
            metricName: 'TriggeredRules',
            statistic: 'sum',
            label: 'detectCriticalFindings',
            dimensionsMap: { RuleName: securityHubCriticalFindingsRule },
        });
        const detectEc2InstanceStateChange = new aws_cloudwatch.Metric({
            namespace: 'AWS/Events',
            metricName: 'TriggeredRules',
            statistic: 'sum',
            label: 'detectEc2InstanceStateChange',
            dimensionsMap: { RuleName: ec2InstanceStateRule },
        });
        const detectHighFindings = new aws_cloudwatch.Metric({
            namespace: 'AWS/Events',
            metricName: 'TriggeredRules',
            statistic: 'sum',
            label: 'detectHighSecurityHubFindings',
            dimensionsMap: { RuleName: securityHubHighFindingsRule },
        });
        const detectMediumFindings = new aws_cloudwatch.Metric({
            namespace: 'AWS/Events',
            metricName: 'TriggeredRules',
            statistic: 'sum',
            label: 'detectMediumSecurityHubFindings',
            dimensionsMap: { RuleName: securityHubMediumFindingsRule },
        });
        const trustedAdvisorAlerts = new aws_cloudwatch.Metric({
            namespace: 'AWS/Events',
            metricName: 'TriggeredRules',
            statistic: 'sum',
            label: 'trustedAdvisorAlerts',
            dimensionsMap: { RuleName: trustedAdvisorAlertsRule },
        });
        const insightsAlerts = new aws_cloudwatch.Metric({
            namespace: 'AWS/Events',
            metricName: 'TriggeredRules',
            statistic: 'sum',
            label: 'insightsAlerts',
            dimensionsMap: { RuleName: insightsAlertsRule },
        });

        dashboard.addWidgets(
            new aws_cloudwatch.SingleValueWidget({
                metrics: [
                    detectAwsConsoleSignIn,
                    detectCloudFormationDrift,
                    detectCriticalFindings,
                    detectHighFindings,
                    detectMediumFindings,
                    detectEc2InstanceStateChange,
                    trustedAdvisorAlerts,
                    insightsAlerts,
                ],
                title: 'CrossResourceEventChecker',
                height: 3,
                width: 24,
                setPeriodToTimeRange: true,
                fullPrecision: false,
            }),
        );

        dashboard.addWidgets(
            new aws_cloudwatch.SingleValueWidget({
                metrics: [
                    statusCheckFailedMetric,
                    statusCheckFailedMetric,
                    statusCheckFailedMetric,
                    statusCheckFailedLinuxMetric,
                ],
                title: 'EC2-StatusCheckFailed',
                height: 3,
                width: 12,
                setPeriodToTimeRange: true,
                fullPrecision: false,
            }),
        );

        dashboard.addWidgets(
            new aws_cloudwatch.SingleValueWidget({
                metrics: [
                    statusCheckFailedMetric,
                    statusCheckFailedMetric,
                    statusCheckFailedMetric,
                    statusCheckFailedLinuxMetric,
                ],
                title: 'EC2-StatusCheckFailed',
                height: 3,
                width: 12,
                setPeriodToTimeRange: true,
                fullPrecision: false,
            }),
        );
        dashboard.addWidgets(
            this.buildAllLogsEuWestSingleValueWidget(
                'Aggregated Log Messages eu-west-1',
            ),
            this.buildLogErrorCountWidget(
                'Aggregated logged error messages eu-west-1',
            ),
            this.buildAllLogsUsEastSingleValueWidget(
                'Aggregated Log Messages us-east-1',
            ),
        );
        dashboard.addWidgets(
            new LogQueryWidget({
                title: 'Latest 20 Logs From The Aggregated Loggroups',
                region: 'eu-west-1',
                logGroupNames: [
                    '/aws/',
                    '/aws/lambda/',
                    '/aws/lambda/',
                    '/aws/lambda/',
                    '/aws/lambda/',
                    `/aws/rds/instance/`,
                    '/aws/*',
                    '/aws/*',
                    '/aws/*',
                    'RDSOSMetrics',
                ],
                queryLines: [
                    'fields @timestamp, @message',
                    'sort @timestamp desc',
                    'limit 20',
                ],
                width: 24,
            }),
        );
        dashboard.addWidgets(
            new LogQueryWidget({
                title: 'Latest 20 Logs From The Aggregated Loggroups In North Virginia',
                region: 'us-east-1',
                logGroupNames: [ '/aws/chatbot/SlackConfig', '/aws/chatbot/SlackConfig' ],
                queryLines: [
                    'fields @timestamp, @message',
                    'sort @timestamp desc',
                    'limit 20',
                ],
                height: 3,
                width: 24,
            }),
        );
        dashboard.addWidgets(
            this.buildBackUpGraphBarWidget(
                'Back-Up Status ',
                'prod',
                `${BackupVaultName}`,
            ),
        );
        dashboard.addWidgets(
            this.buildBackUpGraphBarWidget(
                'Back-Up Status Non ',
                'prod',
                `${BackupVaultName}`,
            ),
        );
        dashboard.addWidgets(
            this.buildBackUpJobsCompletedSingleValueWidget(
                'Back Up Complete',
                `${BackupVaultName}`,
            ),
            this.buildBackUpRestoreSingleValueWidget(
                'Back Up Restore',
                `${BackupVaultName}`,
            ),
            this.buildBackUpRestoreRunningSingleValueWidget(
                'Backup Restore Running',
                `${BackupVaultName}`,
            ),
        );
        dashboard.addWidgets(
            this.buildBackUpRestorePendingSingleValueWidget(
                'Backup Restore Pending',
                `${BackupVaultName}`,
            ),
            this.buildBackUpRecoveryPointsDeletingSingleValueWidget(
                'Backup Recovery Points Deleting',
                `${BackupVaultName}`,
            ),
            this.buildBackUpRecoveryPointsSingleValueWidget(
                'Backup Recovery Points',
                `${BackupVaultName}`,
            ),
        );
        dashboard.addWidgets(
            this.buildBackUpJobsCreatedSingleValueWidget(
                'Backup Jobs Created',
                `${BackupVaultName}`,
            ),
            this.buildBackUpJobsRunningSingleValueWidget(
                'Backup Jobs Running',
                `${BackupVaultName}`,
            ),
            this.buildBackUpRestoreFailedSingleValueWidget(
                'Backup Restore Failed',
                `${BackupVaultName}`,
            ),
        );
        dashboard.addWidgets(
            this.buildRdsBurstGraphWidget('RDS Burst Monitoring Metrics', 'MyRds'),
            this.buildRdsCpuGraphWidget('RDS CPU Monitoring Metrics', 'MyRds'),
            this.buildRdsConnectionsGraphWidget('RDS Connections', 'MyRds'),
            this.buildRdsDiskGraphWidget('RDS Disk Queue Depth', 'MyRds'),
        );
        dashboard.addWidgets(
            this.buildRdsReadLatencyGraphWidget('RDS Read Latency', 'MyRds'),
            this.buildRdsWriteLatencyGraphWidget('RDS Write Latency', 'MyRds'),
            this.buildRdsIOBalanceGraphWidget('RDS IO Balance', 'MyRds'),
            this.buildRdsByteBalanceGraphWidget('RDS Byte Balance', 'MyRds'),
        );
        dashboard.addWidgets(
            this.buildWriteThroughputGraphWidget('R%DS Write Throughput'),
            this.buildBurstBalanceGraphWidget('RDS Burst Balance', 'MyRds'),
            this.buildReadIOPSGraphWidget('RDS Read IOPS', 'MyRds'),
            this.buildWriteIOPSGraphWidget('RDS Write IOPS', 'MyRds'),
        );
        dashboard.addWidgets(
            this.buildSwapUsageGraphWidget('RDS Swap Usage', 'MyRds'),
            this.buildReadThroughputGraphWidget('RDS Read Throughput', 'MyRds'),
            this.buildRdsStorageGraphWidget('RDS storage', 'MyRds'),
            this.buildRdsMemoryGraphWidget('RDS Memory', 'MyRds'),
        );
        dashboard.addWidgets(
            this.buildRDSNetworkTransmitGraphWidget(
                'RDS Network Transmit Throughput',
                'MyRds',
            ),
            this.buildRdsNetworkReceiveGraphWidget(
                'RDS Network Receive Throughput',
                'MyRds',
            ),
        );

        const cloudTrailLogChangeRule = new Rule(this, 'cloud-trail-change', {
            description: 'Detect changes on CloudTrail log configuration',
            ruleName: 'detect-cloudtrail-log-changes',
            enabled: true,
            eventPattern: {
                detailType: [ 'AWS API Call via CloudTrail' ],
                detail: {
                    eventSource: [ 'cloudtrail.amazonaws.com' ],
                    eventName: [ 'StopLogging', 'DeleteTrail', 'UpdateTrail' ],
                },
            },
        });
        cloudTrailLogChangeRule.addTarget(new SnsTopic(chatbotSnsTopic));

        const codePipelineActionExecutionStateChange = new Rule(
            this,
            'codepipeline-action-state-change',
            {
                description: 'Codepipeline action execution state change',
                ruleName: 'detect-codepipeline-state-change',
                enabled: true,
                eventPattern: {
                    detailType: [ 'CodePipeline Action Execution State Change' ],
                    source: [ 'aws.codepipeline' ],
                    detail: {
                        state: [ 'STARTED', 'SUCCEEDED', 'FAILED', 'CANCELED' ],
                    },
                },
            },
        );
        codePipelineActionExecutionStateChange.addTarget(
            new SnsTopic(chatbotSnsTopic),
        );

        const codePipelineExecutionStateChange = new Rule(
            this,
            'codepipeline-execution-state-change',
            {
                description: 'Codepipeline execution state change',
                ruleName: 'detect-codepipeline-execution-state-change',
                enabled: true,
                eventPattern: {
                    source: [ 'aws.codepipeline' ],
                    detailType: [ 'CodePipeline Pipeline Execution State Change' ],
                    detail: {
                        state: [
                            'STARTED',
                            'RESUMED',
                            'FAILED',
                            'SUCCEEDED',
                            'SUPERSEDED',
                            'CANCELED',
                        ],
                    },
                },
            },
        );
        codePipelineExecutionStateChange.addTarget(new SnsTopic(chatbotSnsTopic));

        const codePipelineStageExecutionStateChange = new Rule(
            this,
            'codepipeline-stage-execution-state-change',
            {
                description: 'Codepipeline stage execution state change',
                ruleName: 'detect-codepipeline-stage-execution-state-change',
                enabled: true,
                eventPattern: {
                    source: [ 'aws.codepipeline' ],
                    detailType: [ 'CodePipeline Stage Execution State Change' ],
                    detail: {
                        state: [ 'STARTED', 'RESUMED', 'SUCCEEDED', 'FAILED', 'CANCELED' ],
                    },
                },
            },
        );
        codePipelineStageExecutionStateChange.addTarget(
            new SnsTopic(chatbotSnsTopic),
        );

        const codeBuildStateChange = new Rule(this, 'codebuild-state-change', {
            description: 'Codebuild stage change',
            ruleName: 'detect-codebuild-stage-change',
            enabled: true,
            eventPattern: {
                source: [ 'aws.codebuild' ],
                detailType: [ 'CodeBuild Build State Change' ],
                detail: {
                    'build-status': [ 'IN_PROGRESS', 'SUCCEEDED', 'FAILED', 'STOPPED' ],
                },
            },
        });
        codeBuildStateChange.addTarget(new SnsTopic(chatbotSnsTopic));

        const ec2InstanceStateChange = new Rule(this, 'ec2-instance-state-change', {
            description: 'Ec2 instance state change',
            ruleName: 'detect-ec2-instance-state-change',
            enabled: true,
            eventPattern: {
                source: [ 'aws.ec2' ],
                detailType: [ 'EC2 Instance State-change Notification' ],
                detail: {
                    state: [
                        'shutting-down',
                        'terminated',
                        'stopping',
                        'pending',
                        'running',
                        'stopped',
                    ],
                },
            },
        });
        ec2InstanceStateChange.addTarget(new SnsTopic(chatbotSnsTopic));

        const awsConsoleSignIn = new Rule(this, 'aws-console-sign-in', {
            description: 'Aws console signin',
            ruleName: 'detect-aws-console-sign-in',
            enabled: true,
            eventPattern: {
                source: [ 'aws.signin' ],
                detailType: [ 'AWS Console Sign In via CloudTrail' ],
            },
        });
        awsConsoleSignIn.addTarget(new SnsTopic(chatbotSnsTopic));

        const criticalFindingsRule = new Rule(this, 'critical-findings', {
            description: 'Securityhub findings with threat level critical',
            enabled: true,
            ruleName: 'detect-critical-findings',
            eventPattern: {
                detailType: [ 'Security Hub Findings - Imported' ],
                source: [ 'aws.securityhub' ],
                detail: {
                    findings: {
                        Compliance: {
                            Status: [ 'FAILED' ],
                        },
                        RecordState: [ 'ACTIVE' ],
                        Workflow: {
                            Status: [ 'NEW', 'NOTIFIED' ],
                        },
                        Severity: {
                            Label: [ 'CRITICAL' ],
                        },
                    },
                },
            },
        });
        criticalFindingsRule.addTarget(new SnsTopic(chatbotSnsTopic));
        criticalFindingsRule.addTarget(
            new CloudWatchLogGroup(this.dashBoardLogGroup),
        );

        const highFindingsRule = new Rule(this, 'high-findings', {
            description: 'Securityhub findings with threat level high',
            enabled: true,
            ruleName: 'detect-high-securityhub-findings',
            eventPattern: {
                detailType: [ 'Security Hub Findings - Imported' ],
                source: [ 'aws.securityhub' ],
                detail: {
                    findings: {
                        Compliance: {
                            Status: [ 'FAILED' ],
                        },
                        RecordState: [ 'ACTIVE' ],
                        Workflow: {
                            Status: [ 'NEW', 'NOTIFIED' ],
                        },
                        Severity: {
                            Label: [ 'HIGH' ],
                        },
                    },
                },
            },
        });
        highFindingsRule.addTarget(new SnsTopic(chatbotSnsTopic));
        highFindingsRule.addTarget(new CloudWatchLogGroup(this.dashBoardLogGroup));

        const mediumEventRule = new Rule(this, 'medium-event-rule', {
            description:
                'EventBridge Rule that triggers on Securityhub findings with threat level medium',
            enabled: true,
            ruleName: 'detect-medium-securityhub-findings',
            eventPattern: {
                detailType: [ 'Security Hub Findings - Imported' ],
                source: [ 'aws.securityhub' ],
                detail: {
                    findings: {
                        Compliance: {
                            Status: [ 'FAILED' ],
                        },
                        RecordState: [ 'ACTIVE' ],
                        Workflow: {
                            Status: [ 'NEW', 'NOTIFIED' ],
                        },
                        Severity: {
                            Label: [ 'MEDIUM' ],
                        },
                    },
                },
            },
        });
        mediumEventRule.addTarget(new SnsTopic(chatbotSnsTopic));
        mediumEventRule.addTarget(new CloudWatchLogGroup(this.dashBoardLogGroup));

        const infoEventRule = new Rule(this, 'info-event-rule', {
            description:
                'EventBridge Rule that triggers on Securityhub findings with info and low findings',
            enabled: true,
            ruleName: 'detect-low-securityhub-findings',
            eventPattern: {
                detailType: [ 'Security Hub Findings - Imported' ],
                source: [ 'aws.securityhub' ],
                detail: {
                    findings: {
                        Compliance: {
                            Status: [ 'FAILED' ],
                        },
                        RecordState: [ 'ACTIVE' ],
                        Workflow: {
                            Status: [ 'NEW', 'NOTIFIED' ],
                        },
                        Severity: {
                            Label: [ 'LOW, INFO' ],
                        },
                    },
                },
            },
        });
        infoEventRule.addTarget(new SnsTopic(chatbotSnsTopic));
        infoEventRule.addTarget(new CloudWatchLogGroup(this.dashBoardLogGroup));

        const mediumInsightsRule = new Rule(this, 'medium-insights-rule', {
            description: 'EventBridge Rule that triggers on insights results',
            enabled: true,
            ruleName: 'detect-insight-results',
            eventPattern: {
                detailType: [ 'Security Hub Insight Results' ],
                source: [ 'aws.securityhub' ],
            },
        });
        mediumInsightsRule.addTarget(new SnsTopic(chatbotSnsTopic));
        //mediumInsightsRule.addTarget(new CloudWatchLogGroup(this.dashBoardLogGroup));

        const driftDetectionCheck =
            new aws_config.CloudFormationStackDriftDetectionCheck(
                this,
                'DriftDetection',
            );
        driftDetectionCheck.onComplianceChange('DriftCheckTopic', {
            ruleName: 'detect-cloudformation-drift',
            description: 'Alert on drift detection',
            target: new SnsTopic(chatbotSnsTopic),
        });

        const trustedAdvisorRule = new Rule(this, 'TrustedAdvisorHighFindings', {
            description:
                'Trusted Advisor rule which checks the security of our infrastructure',
            ruleName: 'detect-trusted-advisor-alerts',
            enabled: true,
            eventPattern: {
                source: [ 'aws.trustedadvisor' ],
                detailType: [ 'Trusted Advisor Check Item Refresh Notification' ],
                detail: {
                    status: [ 'WARN', 'ERROR' ],
                    checkName: [
                        'Amazon EC2 instances with Microsoft SQL Server end of support',
                        'Amazon EBS Public Snapshots',
                        'Amazon RDS Public Snapshots',
                        'Amazon RDS Security Group Access Risk',
                        'Amazon Route 53 MX Resource Record Sets and Sender Policy Framework',
                        'Amazon S3 Bucket Permissions',
                        'AWS CloudTrail Logging',
                        'AWS Lambda Functions Using Deprecated Runtimes',
                        'AWS Well-Architected high risk issues for security',
                        'CloudFront Custom SSL Certificates in the IAM Certificate Store',
                        'CloudFront SSL Certificate on the Origin Server',
                        'ELB Listener Security',
                        'ELB Security Groups',
                        'Exposed Access Keys',
                        'IAM Access Key Rotation',
                        'IAM Password Policy',
                        'IAM Use',
                        'MFA on Root Account',
                        'Security Groups - Specific Ports Unrestricted',
                        'Security Groups - Unrestricted Access',
                    ],
                },
            },
        });
        //trustedAdvisorRule.addTarget(new CloudWatchLogGroup(this.csaDashBoardLogGroup));
        trustedAdvisorRule.addTarget(new SnsTopic(chatbotSnsTopic));
    }

    buildTextWidget (): TextWidget {
        return new TextWidget({
            width: 24,
            height: 2,
            markdown: '# Cloudwatch Dashboard',
        });
    }

    buildAllLogsEuWestSingleValueWidget (widgetName: string): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            region: 'eu-west-1',
            height: 3,
            fullPrecision: false,
            width: 6,
            setPeriodToTimeRange: true,
            metrics: [
                this.buildLogMetric(
                    'AWS/Logs',
                    'logged messages eu-west-1',
                    'IncomingLogEvents',
                    'sum',
                    Duration.hours(1),
                ),
            ],
        });
    }

    buildAllLogsUsEastSingleValueWidget (widgetName: string): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            region: 'us-east-1',
            height: 3,
            fullPrecision: false,
            width: 6,
            setPeriodToTimeRange: true,
            metrics: [
                this.buildLogMetric(
                    'AWS/Logs',
                    'logged messages us-east-1',
                    'IncomingLogEvents',
                    'sum',
                    Duration.hours(1),
                ),
            ],
        });
    }

    buildLogErrorCountWidget (widgetName: string): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 6,
            setPeriodToTimeRange: true,
            metrics: [
                this.buildLogMetric(
                    'AWS/Logs',
                    'logged errors',
                    'ErrorCount',
                    'sum',
                    Duration.hours(1),
                ),
            ],
        });
    }

    buildLogMetric (
        namespace: string,
        label: string,
        metricName: string,
        statistic: string,
        period: any,
    ): Metric {
        return new Metric({
            namespace: namespace,
            label: label,
            metricName: metricName,
            statistic: statistic,
            period: period,
        });
    }

    buildWriteThroughputGraphWidget (widgetName: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'WriteThroughput', 'WriteThroughput', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'WriteThroughput',
                    'WriteThroughput',
                    'prod',
                    'rdsId',
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'WriteThroughput',
                    'WriteThroughput',
                    'prod',
                    'rdsId',
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildBurstBalanceGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'BurstBalance', 'BurstBalance', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'BurstBalance',
                    'BurstBalance',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'BurstBalance',
                    'BurstBalance',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildWriteIOPSGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'WriteIOPS', 'WriteIOPS', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'WriteIOPS',
                    'WriteIOPS',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'WriteIOPS',
                    'WriteIOPS',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildSwapUsageGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            right: [
                // this.buildRdsMetric('AWS/RDS', 'SwapUsage', 'SwapUsage', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'SwapUsage',
                    'SwapUsage',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'SwapUsage',
                    'SwapUsage',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildReadThroughputGraphWidget (
        widgetName: string,
        rdsId: string,
    ): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            right: [
                // this.buildRdsMetric('AWS/RDS', 'ReadThroughput', 'ReadThroughput', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'ReadThroughput',
                    'ReadThroughput',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'ReadThroughput',
                    'ReadThroughput',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildReadIOPSGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'ReadIOPS', 'ReadIOPS', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'ReadIOPS',
                    'ReadIOPS',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'ReadIOPS',
                    'ReadIOPS',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsStorageGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'FreeStorageSpace', 'FreeStorageSpace', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'FreeStorageSpace',
                    'FreeStorageSpace',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'FreeStorageSpace',
                    'FreeStorageSpace',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsMemoryGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'FreeMemory', 'FreeMemory', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'FreeMemory',
                    'FreeMemory',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'FreeMemory',
                    'FreeMemory',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsNetworkReceiveGraphWidget (
        widgetName: string,
        rdsId: string,
    ): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            right: [
                // this.buildRdsMetric('AWS/RDS', 'NetworkReceiveThroughput', 'NetworkReceiveThroughput', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'NetworkReceiveThroughput',
                    'NetworkReceiveThroughput',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'NetworkReceiveThroughput',
                    'NetworkReceiveThroughput',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRDSNetworkTransmitGraphWidget (
        widgetName: string,
        rdsId: string,
    ): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            right: [
                // this.buildRdsMetric('AWS/RDS', 'NetworkTransmitThroughput', 'NetworkTransmitThroughput', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'NetworkTransmitThroughput',
                    'NetworkTransmitThroughput',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'NetworkTransmitThroughput',
                    'NetworkTransmitThroughput',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsByteBalanceGraphWidget (
        widgetName: string,
        rdsId: string,
    ): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'EBSByteBalance', 'EBSByteBalance', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'EBSByteBalance',
                    'EBSByteBalance',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'EBSByteBalance',
                    'EBSByteBalance',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsIOBalanceGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'EBSIOBalance', 'EBSIOBalance', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'EBSIOBalance',
                    'EBSIOBalance',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'EBSIOBalance',
                    'EBSIOBalance',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsConnectionsGraphWidget (
        widgetName: string,
        rdsId: string,
    ): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'DatabaseConnections', 'DatabaseConnections', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'DatabaseConnections',
                    'DatabaseConnections',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'DatabaseConnections',
                    'DatabaseConnections',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsDiskGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'DiskQueueDepth', 'DiskQueueDepth', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'DiskQueueDepth',
                    'DiskQueueDepth',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'DiskQueueDepth',
                    'DiskQueueDepth',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsReadLatencyGraphWidget (
        widgetName: string,
        rdsId: string,
    ): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'ReadLatency', 'ReadLatency', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'ReadLatency',
                    'ReadLatency',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'ReadLatency',
                    'ReadLatency',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsWriteLatencyGraphWidget (
        widgetName: string,
        rdsId: string,
    ): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'WriteLatency', 'WriteLatency', 'avg', Duration.minutes(5)),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'WriteLatency',
                    'WriteLatency',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'WriteLatency',
                    'WriteLatency',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsBurstGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                // this.buildRdsMetric('AWS/RDS', 'BurstBalance', 'BurstBalance', 'avg', Duration.minutes(5))
                this.buildRdsMetric(
                    'AWS/RDS',
                    'BurstBalance',
                    'BurstBalance',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'BurstBalance',
                    'BurstBalance',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildRdsCpuGraphWidget (widgetName: string, rdsId: string): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.TIME_SERIES,
            legendPosition: LegendPosition.BOTTOM,
            height: 6,
            width: 6,
            left: [
                this.buildRdsMetric(
                    'AWS/RDS',
                    'CPUUtilization',
                    'CPUUtilization',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                this.buildRdsMetric(
                    'AWS/RDS',
                    'CPUUtilization',
                    'CPUUtilization',
                    'prod',
                    rdsId,
                    'avg',
                    Duration.minutes(5),
                ),
                // new Metric({
                //     namespace: 'AWS/RDS',
                //     metricName: 'CPUUtilization',
                //     dimensionsMap: {DBInstanceIdentifier: `${rdsId}`},
                //     label: `${Environment}-RDS-${rdsId}`,
                //     statistic: 'avg'
                // }),
                // new Metric({
                //     namespace: 'AWS/RDS',
                //     metricName: 'CPUUtilization',
                //     dimensionsMap: {DBInstanceIdentifier: `${rdsId}`},
                //     label: `${Environment}-RDS-${rdsId}`,
                //     statistic: 'avg',
                // })
            ],
        });
    }

    buildBackUpGraphBarWidget (
        widgetName: string,
        env: string,
        vaultName: string,
    ): GraphWidget {
        return new GraphWidget({
            title: widgetName,
            liveData: true,
            setPeriodToTimeRange: true,
            view: GraphWidgetView.BAR,
            legendPosition: LegendPosition.BOTTOM,
            height: 9,
            width: 12,
            left: [
                this.buildBackupMetric(
                    'AWS/Backup',
                    'NumberOfBackupJobsCompleted',
                    'NumberOfBackupJobsCompleted',
                    `${env}-${vaultName}`,
                    'sum',
                    Duration.minutes(5),
                ),
                this.buildBackupMetric(
                    'AWS/Backup',
                    'NumberOfBackupJobsCreated',
                    'NumberOfBackupJobsCreated',
                    `${env}-${vaultName}`,
                    'sum',
                    Duration.minutes(5),
                ),
                this.buildBackupMetric(
                    'AWS/Backup',
                    'NumberOfBackupJobsRunning',
                    'NumberOfBackupJobsRunning',
                    `${env}-${vaultName}`,
                    'sum',
                    Duration.minutes(5),
                ),
                this.buildBackupMetric(
                    'AWS/Backup',
                    'NumberOfRecoveryPointsCompleted',
                    'NumberOfRecoveryPointsCompleted',
                    `${env}-${vaultName}`,
                    'sum',
                    Duration.minutes(5),
                ),
                this.buildBackupMetric(
                    'AWS/Backup',
                    'NumberOfRecoveryPointsDeleting',
                    'NumberOfRecoveryPointsDeleting',
                    `${env}-${vaultName}`,
                    'sum',
                    Duration.minutes(5),
                ),
                this.buildBackupMetric(
                    'AWS/Backup',
                    'NumberOfRestoreJobsCompleted',
                    'NumberOfRestoreJobsCompleted',
                    `${env}-${vaultName}`,
                    'sum',
                    Duration.minutes(5),
                ),
                this.buildBackupMetric(
                    'AWS/Backup',
                    'NumberOfRestoreJobsFailed',
                    'NumberOfRestoreJobsFailed',
                    `${env}-${vaultName}`,
                    'sum',
                    Duration.minutes(5),
                ),
                this.buildBackupMetric(
                    'AWS/Backup',
                    'NumberOfRestoreJobsPending',
                    'NumberOfRestoreJobsPending',
                    `${env}-${vaultName}`,
                    'sum',
                    Duration.minutes(5),
                ),
                this.buildBackupMetric(
                    'AWS/Backup',
                    'NumberOfRestoreJobsRunning',
                    'NumberOfRestoreJobsRunning',
                    `${env}-${vaultName}`,
                    'sum',
                    Duration.minutes(5),
                ),
            ],
        });
    }

    buildBackUpJobsCompletedSingleValueWidget (
        widgetName: string,
        vaultName: string,
    ): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 4,
            setPeriodToTimeRange: true,
            metrics: [
                // this.buildBackupMetric('AWS/Backup', 'NumberOfBackupJobsCompleted', 'NumberOfBackupJobsCompleted', 'sum', Duration.minutes(5)),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfBackupJobsCompleted',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfBackupJobsCompleted',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
            ],
        });
    }

    buildBackUpJobsCreatedSingleValueWidget (
        widgetName: string,
        vaultName: string,
    ): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 4,
            setPeriodToTimeRange: true,
            metrics: [
                // this.buildBackupMetric('AWS/Backup', 'NumberOfBackupJobsCreated', 'NumberOfBackupJobsCreated', 'sum', Duration.minutes(5)),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfBackupJobsCreated',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfBackupJobsCreated',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
            ],
        });
    }

    buildBackUpJobsRunningSingleValueWidget (
        widgetName: string,
        vaultName: string,
    ): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 4,
            setPeriodToTimeRange: true,
            metrics: [
                // this.buildBackupMetric('AWS/Backup', 'NumberOfBackupJobsRunning', 'NumberOfBackupJobsRunning', 'sum', Duration.minutes(5)),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfBackupJobsRunning',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfBackupJobsRunning',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
            ],
        });
    }

    buildBackUpRecoveryPointsSingleValueWidget (
        widgetName: string,
        vaultName: string,
    ): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 4,
            setPeriodToTimeRange: true,
            metrics: [
                // this.buildBackupMetric('AWS/Backup', 'NumberOfRecoveryPointsCompleted', 'NumberOfRecoveryPointsCompleted', 'sum', Duration.minutes(5)),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRecoveryPointsCompleted',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRecoveryPointsCompleted',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
            ],
        });
    }

    buildBackUpRecoveryPointsDeletingSingleValueWidget (
        widgetName: string,
        vaultName: string,
    ): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 4,
            setPeriodToTimeRange: true,
            metrics: [
                // this.buildBackupMetric('AWS/Backup', 'NumberOfRecoveryPointsDeleting', 'NumberOfRecoveryPointsDeleting', 'sum', Duration.minutes(5)),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRecoveryPointsCompleted',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRecoveryPointsCompleted',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
            ],
        });
    }

    buildBackUpRestoreSingleValueWidget (
        widgetName: string,
        vaultName: string,
    ): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 4,
            setPeriodToTimeRange: true,
            metrics: [
                // this.buildBackupMetric('AWS/Backup', 'NumberOfRestoreJobsCompleted', 'NumberOfRestoreJobsCompleted', 'sum', Duration.minutes(5)),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRestoreJobsCompleted',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRestoreJobsCompleted',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
            ],
        });
    }

    buildBackUpRestoreFailedSingleValueWidget (
        widgetName: string,
        vaultName: string,
    ): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 4,
            setPeriodToTimeRange: true,
            metrics: [
                // this.buildBackupMetric('AWS/Backup', 'NumberOfRestoreJobsFailed', 'NumberOfRestoreJobsFailed', 'sum', Duration.minutes(5)),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRestoreJobsFailed',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRestoreJobsFailed',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
            ],
        });
    }

    buildBackUpRestorePendingSingleValueWidget (
        widgetName: string,
        vaultName: string,
    ): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 4,
            setPeriodToTimeRange: true,
            metrics: [
                // this.buildBackupMetric('AWS/Backup', 'NumberOfRestoreJobsPending', 'NumberOfRestoreJobsPending', 'sum', Duration.minutes(5)),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRestoreJobsPending',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRestoreJobsPending',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
            ],
        });
    }

    buildBackUpRestoreRunningSingleValueWidget (
        widgetName: string,
        vaultName: string,
    ): SingleValueWidget {
        return new SingleValueWidget({
            title: widgetName,
            height: 3,
            fullPrecision: false,
            width: 4,
            setPeriodToTimeRange: true,
            metrics: [
                // this.buildBackupMetric('AWS/Backup', 'NumberOfRestoreJobsRunning', 'NumberOfRestoreJobsRunning', 'sum', Duration.minutes(5)),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRestoreJobsRunning',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
                new Metric({
                    namespace: 'AWS/Backup',
                    metricName: 'NumberOfRestoreJobsRunning',
                    dimensionsMap: { BackupVaultName: 'MyBackupVaultName' },
                    label: 'MyBackupVaultLabel',
                    statistic: 'sum',
                }),
            ],
        });
    }

    buildBackupMetric (
        namespace: string,
        label: string,
        metricName: string,
        vaultName: string,
        statistic: string,
        period: any,
    ): Metric {
        return new Metric({
            namespace: namespace,
            label: label,
            metricName: metricName,
            dimensionsMap: { BackupVaultName: vaultName },
            statistic: statistic,
            period: period,
        });
    }

    buildRdsMetric (
        namespace: string,
        label: string,
        metricName: string,
        env: string,
        rdsId: string,
        statistic: string,
        period: any,
    ): Metric {
        return new Metric({
            namespace: namespace,
            label: `${env}-RDS-${rdsId}`,
            metricName: metricName,
            dimensionsMap: { DBInstanceIdentifier: rdsId },
            statistic: statistic,
            period: period,
        });
    }
}
```
