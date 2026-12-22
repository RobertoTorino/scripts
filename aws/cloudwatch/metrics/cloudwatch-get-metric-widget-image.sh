#!/usr/bin/env bash
#aws cloudwatch get-metric-widget-image --metric-widget 'JSON_GOES_HERE' | grep MetricWidgetImage | awk '{split($0,a,"\""); print a[4]}' | base64 --decode > graph.png
aws cloudwatch get-metric-widget-image --metric-widget '
{
    "view": "timeSeries",
    "stat": "Average",
    "period": 300,
    "stacked": false,
    "yAxis": {
        "left": {
            "min": 0
        }
    },
    "metrics": [
        [ "AWS/EC2", "CPUUtilization", "InstanceId", "i-0df623448baf4f9e4", { "label": "i-0df623448baf4f9e4 (Oracle-Instant-Client-cf)" } ],
        [ "...", "i-033db211e66550a21", { "label": "i-033db211e66550a21 (CsaMonitoringStackNonProd/autoScalingGroup)" } ]
    ],
    "title": "CPU utilization (%)",
    "width": 1431,
    "height": 200,
    "start": "-PT3H",
    "end": "P0D"
}' | grep MetricWidgetImage | awk '{split($0,a,"\""); print a[4]}' | base64 --decode > graph.png
#[--cli-input-json | --cli-input-yaml] \
#[--generate-cli-skeleton value]
#'
#{
#    "view": "singleValue",
#    "stacked": false,
#    "stat": "Average",
#    "period": 2592000,
#    "setPeriodToTimeRange": true,
#    "sparkline": false,
#    "metrics": [
#        [ { "expression": "SELECT AVG(CPUUtilization) FROM \"AWS/EC2\" GROUP BY InstanceId", "label": "Query1", "id": "q1" } ]
#    ],
#    "width": 1401,
#    "height": 200,
#    "start": "-PT1008H",
#    "end": "P0D"
#}' | grep MetricWidgetImage | awk '{split($0,a,"\""); print a[4]}' | base64 --decode > graph.png`
