#!/bin/sh

alias assume="source assume"
# The retention period feature must be configured to establish how long log events are kept in Amazon CloudWatch Logs.
# Just like metric filters, retention settings are assigned to log groups and the retention period assigned to a log group is applied to their log streams as well.
# Amazon CloudWatch Logs bring together logs from your various systems, applications, and AWS services into one incredibly scalable service.
# Amazon CloudWatch Logs provides the capability to oversee, retain, and retrieve your log files sources like Amazon EC2 instances, CloudTrail, Route 53, and more.
# Maintaining log records for a minimum of 1 year can be advantageous in adhering to log retention regulations.
# Also, if the retention period for a log group is not configured, the log data will be retained indefinitely.

# Set your aws profile in the terminal
assume DISTRIBUTIE-769369456184

echo "Set your aws profile in the terminal window where the script is running."
echo "An empty result file means all loggroups have a retention period."
# Date in this format [2024-08-07-11:21:15].
DATE=$(date +%Y-%m-%d-%H:%M:%S)

# Check AWS id and alias
ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo "*** $ID - $ALIAS ***"

# find loggroups without retention and write results to file.
for GROUP in $(aws logs describe-log-groups --max-items 10000 | jq -r '.logGroups[] | select (has("retentionInDays") | 60).logGroupName')""
do
echo "$GROUP" >> "$DATE"-loggroup_results_"$ID".json

# Accepted values are: 1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1096, 1827, 2192, 2557, 2922, 3288, and 3653.
# Uncomment this line if you are ok to set retention in days, it's set to 365 here, then run the script again.
aws --output json  logs put-retention-policy --log-group-name "$GROUP" --retention-in-days 365
done
