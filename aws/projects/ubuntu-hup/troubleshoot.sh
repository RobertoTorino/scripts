#!/bin/sh
# use --debug for verbose logging.
# run this script to connect to the acceptance node.
# !the instance id can change after a new deployment.

sudo tail -n 50 /var/log/user-data-output.log
sudo tail -n 50 /var/log/cloud-init-output.log
sudo tail -n 50 /var/log/lastlog

cat /opt/aws/amazon-cloudwatch-agent/logs/amazon-cloudwatch-agent.log


# Check if IMDSv2 properly configured
curl -X PUT -H "X-aws-ec2-metadata-token-ttl-seconds: 21600" -s -o /dev/null -w "%{http_code}\n" http://169.254.169.254/latest/api/token

## imdsv2
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/ -w "\n"

## Get instance id
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H \
  "X-aws-ec2-metadata-token-ttl-seconds: 21600") && curl -H \
  "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id -w "\n"

## Reboot instance:
aws ec2 reboot-instances --instance-ids i-00a130bf970d62c5e

## Get session token:
curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600"
curl -H "X-aws-ec2-metadata-token: AQAEABMmo01mg65Gn68zO6x0xqDjxhFjSR_OZv8LanEoZUf6-DoDFg==" http://169.254.169.254/latest/user-data

# Check the standard CloudInit log files:
sudo cat /var/log/cloud-init.log
sudo cat /var/log/cloud-init-output.log

# find latest logs
sudo find /var/log -type f -mtime -1 | xargs ls -ltr

# Use the following command to confirm that the agent is running:
ps aux | grep amazon-cloudwatch-agent

# verify that the json config file was created as expected:
cat /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent.json

# Start the CloudWatch agent configuration wizard by entering the following:
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-config-wizard

# Validate the configuration file
sudo jq . /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent.json

printf "Starting user-data script on: " && date
apt-get update -y
apt-get upgrade -y

# Install dependencies
apt-get install -y unzip curl wget

# Install Amazon CloudWatch Agent
wget https://s3.amazonaws.com/amazoncloudwatch-agent/ubuntu/amd64/latest/amazon-cloudwatch-agent.deb
dpkg -i -E ./amazon-cloudwatch-agent.deb
mkdir -p /opt/aws/amazon-cloudwatch-agent/bin/

# Install any missing dependencies
apt-get install -f -y

# Download AWS CLI v2 installer
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"

# Unzip the AWS CLI v2 installer
unzip awscliv2.zip

# Install AWS CLI v2
sudo ./aws/install

# Verify AWS CLI v2 installation
aws --version

# Check the cloudwatch-agent log files for more details:
sudo tail -f /var/log/amazon/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log

# Run this command to check if you get the metadata keys from the instance:
curl -X PUT -H "X-aws-ec2-metadata-token-ttl-seconds: 21600" -s -o /dev/null -w "%{http_code}\n" http://169.254.169.254/latest/api/token
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/ -w "\n"

# Fetch the IMDSv2 token, valid for 6 hours
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id
curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-type
curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/ami-id
curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/tags/instance/AutoScalingGroupName
curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/hostname

# copy the file
sudo cp /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent.json /opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json

# recommended name convention:
sudo nano opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json

# After fetching the configuration, start the agent with the following command:
# -a start ensures the agent begins running with the current configuration.
# -m ec2 ensures the agent fetches data dynamically from the instance's metadata service to populate configuration fields or attach appropriate dimensions.
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
    -a start \
    -m ec2

# Run this command to verify the configuration:
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
    -a fetch-config \
    -m ec2 \
    -c file:/opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent.json

# This displays the agent's status and configuration details.
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a status

# After changing the configuration file restart the agent:
sudo systemctl restart amazon-cloudwatch-agent

# Check the status of the agent
sudo systemctl status amazon-cloudwatch-agent

# Edit the configuration file
sudo nano /opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json
sudo nano /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent.json
sudo nano /opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.toml

# Get the installed ssm version:
aws ssm describe-instance-information \
  --query "InstanceInformationList[*].[InstanceId,PlatformName,AgentVersion]" \
  --output table

# Get the config from parameter store
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
    -a fetch-config \
    -m ec2 \
    -c ssm:AmazonCloudWatch-linux -s

# After changing the configuration file restart the agent:
sudo systemctl restart amazon-cloudwatch-agent

## Create the CloudWatch Agent configuration file
#cat <<EOF > /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent.json
{
  "agent": {
    "logfile": "/opt/aws/amazon-cloudwatch-agent/logs/amazon-cloudwatch-agent.log"
  },
  "logs": {
    "logs_collected": {
      "files": {
        "collect_list": [
          {
            "file_path": "/opt/aws/amazon-cloudwatch-agent/logs/amazon-cloudwatch-agent.log",
            "log_group_name": "/aws/ec2/paradise-ubuntu-node-logs-{instance_id}",
            "log_stream_name": "{instance_id}-amazon-cloudwatch-agent-logs",
            "retention_in_days": 30
          },
          {
            "file_path": "/var/log/syslog",
            "log_group_name": "/aws/ec2/paradise-ubuntu-node-logs-{instance_id}",
            "log_stream_name": "{instance_id}_{hostname}-sys-logs",
            "retention_in_days": 30
          },
          {
            "file_path": "/var/log/auth.log",
            "log_group_name": "/aws/ec2/paradise-ubuntu-node-logs-{instance_id}",
            "log_stream_name": "{instance_id}-auth-logs",
            "retention_in_days": 30
          },
          {
            "file_path": "/var/log/kern.log",
            "log_group_name": "/aws/ec2/paradise-ubuntu-node-logs-{instance_id}",
            "log_stream_name": "{instance_id}-kern-logs",
            "retention_in_days": 30
          },
          {
            "file_path": "/var/log/cloud-init.log",
            "log_group_name": "/aws/ec2/paradise-ubuntu-node-logs-{instance_id}",
            "log_stream_name": "{instance_id}-cloud-init-logs",
            "retention_in_days": 30
          },
          {
            "file_path": "/var/log/amazon/ssm/errors.log",
            "log_group_name": "/aws/ec2/paradise-ubuntu-node-logs-{instance_id}",
            "log_stream_name": "{instance_id}-ssm-errors-logs",
            "retention_in_days": 30
          },
          {
            "file_path": "node-test-results.log",
            "log_group_name": "/aws/ec2/paradise-ubuntu-node-logs-{instance_id}",
            "log_stream_name": "{instance_id}-node-test-results.log",
            "retention_in_days": 30
          }
        ]
      }
    }
  }
}
#EOF

Load the configuration file:
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -c ssm:AmazonCloudWatch-linux

Check the cloudwatch agent's status and configuration:
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a status

Check the status of the Cloudwatch agent service:
sudo systemctl status amazon-cloudwatch-agent

Check the Cloudwatch agent logs for any errors:
sudo tail -f /var/log/amazon/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log

Check the Cloudwatch Agent configuration file:
sudo nano /opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.toml

Check the dedicated Cloudwatch loggroup for errors, go to Cloudwatch insights and select the query:

temp root:
sudo -i

## Functional Testing
#### Verify that the instance allows SSH connections.
Run this SHH command in your terminal:
SSH connection on AWS account Paradise prod for instance HUP-A:
```
ssh -i ~/.certs/$ParadiseUbuntuNode.pem ubuntu@10.232.40.112
```
SSH connection on AWS account Paradise prod for instance HUP-B:
```
ssh -i ~/.certs/$ParadiseUbuntuNode.pem ubuntu@10.232.40.114
```
SSH connection on AWS account Paradise prod for instance HUP-C:
```
ssh -i ~/.certs/$ParadiseUbuntuNode.pem ubuntu@10.232.40.116
```

#### When logged into the system you can check the following:
Check how long the system is running:
```
uptime
```
Check disk usage:
```
df -h
```
Check memory usage:
```
free -h
```
Check for Running Processes
```
top
```

### Ensure that only IMDSv2 is enabled.
Run this command on the instance and check if the output is a 200, which means IMDSv2 is properly configured.
```
curl -X PUT -H "X-aws-ec2-metadata-token-ttl-seconds: 21600" -s -o /dev/null -w "%{http_code}\n" http://169.254.169.254/latest/api/token
```
Run this command to check if you get the metadata keys from the instance:
```
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/ -w "\n"
```
Run this command to check if you get the instance id from the IMDSv2 metadata keys, you can also try other keys:
```
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H \
"X-aws-ec2-metadata-token-ttl-seconds: 21600") && curl -H \
"X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id -w "\n"
```

### Ensure the CloudWatch Agent is running and correctly pushing metrics/logs.
Check the cloudwatch agent's status and configuration:
```
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a status
```
Outpout should look like this when everything is ok:
```json
{
"status": "running",
"starttime": "2024-11-22T17:36:42+00:00",
"configstatus": "configured",
"version": "1.300048.1b904"
}
```
Check the status of the Cloudwatch agent service:
```
sudo systemctl status amazon-cloudwatch-agent
```
Check the Cloudwatch agent logs for any errors:
```
sudo tail -f /var/log/amazon/amazon-cloudwatch-agent/amazon-cloudwatch-agent.log
```
Check the Cloudwatch Agent configuration file:
```
sudo nano /opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.toml
```
Check the dedicated Cloudwatch loggroup for errors, go to Cloudwatch insights and select the query:
```
find_errors
```
then select the loggroup you wish to query.


### Check if the Crowdstrike sensor is installed and the service is running
!Notice: after placing the tag and running the instance the sensor is not immediately installed, an AWS Lambda function is used to install the sensor and is triggered 3 times a day: at 05:50, 12:50 and 18:50 (Brussels time).
The check on Crowdstrike compliance runs every hour, therefore it could be possible that your instance is marked as non-compliant.
A better approach would be to install the sensor manual which is explained below in the instructions on how to create a custom image.
Get the Crowdstrike version info:
```
sudo /opt/CrowdStrike/falconctl -g --version
```
Check the status of the Crowdstrike sensor:
```
sudo systemctl status falcon-sensor
```
Check if the Crowdstrike logs are present:
```
sudo journalctl -u falcon-sensor
```

### Check if the Rapid7 agent is installed and the service is running
!Notice: after placing the tag and running the instance the agent is not immediately installed, an AWS Lambda function (dpg-rapid7-deploy-cf) is used to install the agent and triggered 5 times a day at 6:50, 9:50, 12:50, 15:50 and 23:50 (Brussels time).
A better approach would be to install the agent manual which is explained below in the instructions on how to create a custom image.
Get Rapid7 version info:
```
sudo /opt/rapid7/ir_agent/ir_agent --version
```
Check the status of the Rapid7 agent:
```
sudo systemctl status ir_agent
```
Check if the Rapid7 logs are present:
```
sudo journalctl -u ir_agent
```

# Get Ip addresses of all instances, json format:
aws ec2 describe-instances --query "Reservations[*].Instances[*].{InstanceID:InstanceId,Name:Tags[?Key=='Name']|[0].Value,PrivateIP:PrivateIpAddress,PublicIP:PublicIpAddress}" --output json
# Get Ip addresses of all instances, table format:
aws ec2 describe-instances --filters "Name=instance-state-name,Values=running" --query "Reservations[*].Instances[*].{InstanceID:InstanceId,Name:Tags[?Key=='Name']|[0].Value,PrivateIP:PrivateIpAddress,PublicIP:PublicIpAddress}" --output table

# Get RDS endpoint of all rds's, json format:
aws rds describe-db-instances --query "DBInstances[].{DBInstanceIdentifier:DBInstanceIdentifier,Endpoint:Endpoint.Address,Port:Endpoint.Port,Engine:Engine}" --output json
# Get RDS endpoint of all rds's, table format:
aws rds describe-db-instances --query "DBInstances[].{DBInstanceIdentifier:DBInstanceIdentifier,Endpoint:Endpoint.Address,Port:Endpoint.Port,Engine:Engine}" --output table


# Test Reachability
aws ec2 describe-network-interfaces --filters "Name=private-dns-name,Values=rod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com" --query "NetworkInterfaces[].Association"
aws ec2 describe-network-interfaces --filters "Name=private-dns-name,Values=prod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com" --query "NetworkInterfaces[].Association"
nc -zv prod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com 1521
