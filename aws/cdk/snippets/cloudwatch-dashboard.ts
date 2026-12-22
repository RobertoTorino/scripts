import {
  aws_cloudwatch_actions as cloudwatch_actions, aws_sns as sns, aws_ssm as ssm, Duration,
} from 'aws-cdk-lib';
import {
  Alarm,
  AlarmStatusWidget,
  ComparisonOperator,
  Dashboard,
  GraphWidget,
  GraphWidgetView,
  MathExpression,
  Metric,
  PeriodOverride,
  TreatMissingData,
} from 'aws-cdk-lib/aws-cloudwatch';
import { FilterPattern, LogGroup, MetricFilter } from 'aws-cdk-lib/aws-logs';
import { Construct } from 'constructs';
import { Dpg } from './dpg';

interface DashboardProps {
    applicationName: string;
    environmentName: string;
    region: string;
}

export class CloudWatchDashboard extends Dashboard {
  private readonly scope: Construct;
  private readonly applicationName: string;
  private readonly environmentName: string;
  private readonly region: string;
  public readonly alarmTopic: sns.ITopic;

  constructor(scope: Construct, id: string, props: DashboardProps) {
    super(scope, id, {
      dashboardName: `${props.environmentName}-${props.applicationName}-dashboard`,
      start: '-PT6H',
      periodOverride: PeriodOverride.INHERIT,
    });

    this.scope = scope;
    this.applicationName = props.applicationName;
    this.environmentName = props.environmentName;
    this.region = props.region;

    const topicArn = ssm.StringParameter.valueForStringParameter(this, '/chatbot/ecs-issues-slack-channel/topic-arn');
    this.alarmTopic = sns.Topic.fromTopicArn(this, 'ECSIssuesSlackChannelTopic', topicArn);
  }

  enableUpWidget() {
    const loadBalancerName = ssm.StringParameter.valueForStringParameter(
      this,
      `/${this.environmentName}/${this.applicationName}/application-loadbalancer-full-name`,
    );
    const targetGroupName = ssm.StringParameter.valueForStringParameter(
      this,
      `/${this.environmentName}/${this.applicationName}/application-loadbalancer-tg-full-name`,
    );

    const upMetric = new Metric({
      namespace: 'AWS/ApplicationELB',
      metricName: 'HealthyHostCount',
      region: this.region,
      dimensionsMap: { LoadBalancer: loadBalancerName, TargetGroup: targetGroupName },
      period: Duration.minutes(1),
      statistic: 'min',
    });

    const upAlarm = new Alarm(this.scope, 'UpAlarm', {
      alarmName: `${this.environmentName}-${this.applicationName}-UpAlarm`,
      metric: upMetric,
      threshold: 1,
      comparisonOperator: ComparisonOperator.LESS_THAN_THRESHOLD,
      evaluationPeriods: 1,
      alarmDescription: `${this.environmentName}-${this.applicationName} Up Alert`,
      treatMissingData: TreatMissingData.IGNORE,
    });
    upAlarm.addAlarmAction(new cloudwatch_actions.SnsAction(this.alarmTopic));
    upAlarm.addOkAction(new cloudwatch_actions.SnsAction(this.alarmTopic));

    const upWidget = new AlarmStatusWidget({ title: 'Up status', alarms: [upAlarm], height: 2 });
    this.addWidgets(upWidget);
  }

  enableLoggedErrorsWidget() {
    const metric_name = `${this.environmentName}-LoggedServiceErrors`;
    const metric_namespace = `${this.applicationName}`;
    const loggedErrorsLogGroupName = ssm.StringParameter.valueForStringParameter(
      this,
      `/${this.environmentName}/${this.applicationName}/log-group-name`,
    );

    const loggedErrorsMetric = new Metric({
      metricName: metric_name,
      namespace: metric_namespace,
      period: Duration.minutes(5),
      statistic: 'avg',
    });

    new MetricFilter(this, 'LoggedErrorsMetricFilter', {
      metricName: metric_name,
      metricNamespace: metric_namespace,
      logGroup: LogGroup.fromLogGroupName(this.scope, 'PDSLogGroup', loggedErrorsLogGroupName),
      filterPattern: FilterPattern.stringValue('$.level', '==', 'ERROR'),
      metricValue: '1',
    });

    const loggedErrorsAlarm = new Alarm(this.scope, 'LoggedErrorsAlarm', {
      metric: loggedErrorsMetric,
      evaluationPeriods: 1,
      actionsEnabled: true,
      alarmName: `${this.environmentName}-${this.applicationName}-LoggedErrorsAlarm`,
      alarmDescription: `${this.environmentName}-${this.applicationName} Logged errors`,
      comparisonOperator: ComparisonOperator.GREATER_THAN_THRESHOLD,
      treatMissingData: TreatMissingData.NOT_BREACHING,
      threshold: 0,
    });
    loggedErrorsAlarm.addAlarmAction(new cloudwatch_actions.SnsAction(this.alarmTopic));
    loggedErrorsAlarm.addOkAction(new cloudwatch_actions.SnsAction(this.alarmTopic));
    const loggedErrorsWidget = new AlarmStatusWidget({ title: 'Logged errors', alarms: [loggedErrorsAlarm], height: 2 });

    this.addWidgets(loggedErrorsWidget);
  }

  enableApiGatewayWidgets(props: { apiGatewayName: string, apiGatewayStageName: string }) {
    [
      { title: '2xx', outcome: 'SUCCESS' },
      { title: '4xx', outcome: 'CLIENT_ERROR' },
      { title: '5xx', outcome: 'SERVER_ERROR' },
    ].forEach((httpWidget) => {
      const widget = new GraphWidget({
        title: httpWidget.title,
        region: this.region,
        statistic: 'Sum',
        stacked: true,
        liveData: true,
        view: GraphWidgetView.TIME_SERIES,
        height: 6,
      });
      const metric = new MathExpression({
        expression: `SEARCH('{${this.applicationName},exception,method,outcome,region,stack,status,uri}`
          + ` MetricName="http.server.requests.count" stack="${this.environmentName}" outcome="${httpWidget.outcome}"', 'Average', 300)`,
        period: Duration.minutes(5),
        usingMetrics: {},
        label: "${PROP('Dim.uri')}",
      });
      widget.addLeftMetric(metric);
      this.addWidgets(widget);
    });

    // apiGatewayLatencyWidget
    const apiGatewayLatencyMetric = new Metric({
      namespace: 'AWS/ApiGateway',
      metricName: 'Latency',
      region: this.region,
      dimensionsMap: { ApiName: props.apiGatewayName, Stage: props.apiGatewayStageName },
      period: Duration.minutes(1),
      statistic: 'max',
    });
    const apiGatewayLatencyAlarm = new Alarm(this.scope, 'ApiGatewayLatencyAlarm', {
      alarmName: `${this.environmentName}-${this.applicationName}-ApiGatewayLatencyAlarm`,
      metric: apiGatewayLatencyMetric,
      threshold: 11000,
      comparisonOperator: ComparisonOperator.GREATER_THAN_THRESHOLD,
      evaluationPeriods: 1,
      alarmDescription: `${this.environmentName}-${this.applicationName} Api Gateway latency`,
      treatMissingData: TreatMissingData.IGNORE,
    });
    apiGatewayLatencyAlarm.addAlarmAction(new cloudwatch_actions.SnsAction(this.alarmTopic));
    apiGatewayLatencyAlarm.addOkAction(new cloudwatch_actions.SnsAction(this.alarmTopic));
    const apiGatewayLatencyWidget = new AlarmStatusWidget({ title: 'Api Gateway latency above 11s', alarms: [apiGatewayLatencyAlarm], height: 2 });

    // apiGatewayIntegrationLatencyWidget
    const apiGatewayIntegrationLatencyMetric = new Metric({
      namespace: 'AWS/ApiGateway',
      metricName: 'IntegrationLatency',
      region: this.region,
      dimensionsMap: { ApiName: props.apiGatewayName, Stage: props.apiGatewayStageName },
      period: Duration.minutes(1),
      statistic: 'max',
    });
    const apiGatewayIntegrationLatencyAlarm = new Alarm(this.scope, 'ApiGatewayIntegrationLatencyAlarm', {
      alarmName: `${this.environmentName}-${this.applicationName}-ApiGatewayIntegrationLatencyAlarm`,
      metric: apiGatewayIntegrationLatencyMetric,
      threshold: 11000,
      comparisonOperator: ComparisonOperator.GREATER_THAN_THRESHOLD,
      evaluationPeriods: 1,
      alarmDescription: `${this.environmentName}-${this.applicationName} Api Gateway integration latency`,
      treatMissingData: TreatMissingData.IGNORE,
    });
    apiGatewayIntegrationLatencyAlarm.addAlarmAction(new cloudwatch_actions.SnsAction(this.alarmTopic));
    apiGatewayIntegrationLatencyAlarm.addOkAction(new cloudwatch_actions.SnsAction(this.alarmTopic));
    const apiGatewayIntegrationLatencyWidget = new AlarmStatusWidget({
      title: 'Api Gateway integration latency above 11s',
      alarms: [apiGatewayIntegrationLatencyAlarm],
      height: 2,
    });
    this.addWidgets(apiGatewayLatencyWidget, apiGatewayIntegrationLatencyWidget);
  }

  enableDeadLetterQueueWidget(props: { queueName: string, alarmName: string }) {
    const deadLetterQueueMetric = new Metric({
      namespace: 'AWS/SQS',
      metricName: 'ApproximateNumberOfMessagesVisible',
      region: this.region,
      dimensionsMap: { QueueName: props.queueName },
      period: Duration.minutes(5),
      statistic: 'max',
    });

    const deadLetterQueueAlarm = new Alarm(this.scope, `${Dpg.toPascalCase(props.alarmName)}DlqAlarm`, {
      alarmName: `${this.environmentName}-${this.applicationName}-${props.alarmName}-dlq-alarm`,
      metric: deadLetterQueueMetric,
      threshold: 0,
      comparisonOperator: ComparisonOperator.GREATER_THAN_THRESHOLD,
      evaluationPeriods: 1,
      alarmDescription: `${this.environmentName}-${this.applicationName} Messages on the dlq`,
      treatMissingData: TreatMissingData.IGNORE,
    });
    deadLetterQueueAlarm.addAlarmAction(new cloudwatch_actions.SnsAction(this.alarmTopic));
    deadLetterQueueAlarm.addOkAction(new cloudwatch_actions.SnsAction(this.alarmTopic));
    const deadLetterQueueWidget = new AlarmStatusWidget({ title: 'Messages on the dlq', alarms: [deadLetterQueueAlarm], height: 2 });
    this.addWidgets(deadLetterQueueWidget);
  }
}
