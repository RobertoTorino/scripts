#!/bin/sh
# for session manager to work you need the AWS CLI and the Session Manager plugin:
# https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html
# https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html
# use --debug for verbose logging.
# run this script to connect to the acceptance node.
# !the instance id can change after a new deployment.
alias assume="source assume"
PROFILE="PARADISE-PROD-691915824634"
assume $PROFILE
#HUP-A 10.232.40.112
INSTANCE_ID="i-0597f32c39b03ad04"
# HUP-B 10.232.40.114
# INSTANCE_ID="i-0e6657aacff671ec3"
# HUP-C 10.232.40.116
# INSTANCE_ID="i-0a17c80a593ac5225"
# HUP-D 10.232.40.116
# INSTANCE_ID="i-07c511a72560d4395"

aws ssm start-session --target $INSTANCE_ID

##Get the config from parameter store
#sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
#    -a fetch-config \
#    -m ec2 \
#    -c ssm:AmazonCloudWatch-linux -s

##After changing the configuration file restart the agent:
#sudo systemctl restart amazon-cloudwatch-agent

# aws s3 cp s3://custom-imagebuilder-bucket/paradise-scripts/test-ubuntu-node.sh test-ubuntu-node.sh
# aws s3 cp s3://custom-imagebuilder-bucket/paradise-scripts/test-connections.sh test-connections.sh
# npx cdk diff --no-change-set --strict ParadiseProdImageBuilderStack
