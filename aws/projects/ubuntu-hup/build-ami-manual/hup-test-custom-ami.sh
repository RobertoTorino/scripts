#!/bin/bash

# new file: sudo nano test-ami.sh
# change permissions: sudo chmod 755 test-ami.sh
# run with: sudo ./test-ami.sh

LOG_FILE="ami-test-results.log"
echo "Starting AMI Tests - $(date)" > $LOG_FILE

# Function to log results
log_result() {
    echo -e "$1" | tee -a $LOG_FILE
}

# Check if the system is online and functioning as expected
log_result "\n[TEST 1] System Uptime Test."
log_result "Checking system uptime."
uptime | tee -a $LOG_FILE

# Application/Service Functionality Test
log_result "\n[TEST 2] Application/Service Functionality Test"
log_result "Checking basic web server functionality (if applicable)..."
if curl -s http://localhost >/dev/null 2>&1; then
    log_result "SUCCESS: Web server is responding."
else
    log_result "FAILURE: Web server is not responding."
fi

# Network Connectivity Test
log_result "\n[TEST 3] Network Connectivity Test"
log_result "Pinging Google..."
if ping -c 4 google.com >/dev/null 2>&1; then
    log_result "SUCCESS: Network connectivity to the internet is working."
else
    log_result "FAILURE: No network connectivity to the internet."
fi

# Disk Configuration Test
log_result "\n[TEST 4] Disk Configuration Test"
log_result "Checking disk space and volumes."
df -h | tee -a $LOG_FILE
lsblk | tee -a $LOG_FILE

# Resource Consumption Test
log_result "\n[TEST 5] Resource Consumption Test"
log_result "Checking resource usage."
top -bn1 | head -10 | tee -a $LOG_FILE

# Boot Time Test
log_result "\n[TEST 6] Boot Time Test"
log_result "Analyzing boot time..."
sudo systemd-analyze 2>&1 | tee -a $LOG_FILE
sudo journalctl -b | tail -20 | tee -a $LOG_FILE

# Security Configuration Test
log_result "\n[TEST 7] Security Configuration Test"
log_result "Checking open ports."
sudo ss -tuln | tee -a $LOG_FILE
log_result "Checking firewall status (if UFW is installed)..."
if sudo ufw status >/dev/null 2>&1; then
    sudo ufw status | tee -a $LOG_FILE
else
    log_result "Firewall (UFW) is not installed."
fi

# File and Directory Integrity Test
log_result "\n[TEST 8] File and Directory Integrity Test"
TEST_PATH="/var/log/"
log_result "Checking integrity of $TEST_PATH..."
if [ -e "$TEST_PATH" ]; then
    ls -l "$TEST_PATH" | tee -a $LOG_FILE
    log_result "SUCCESS: $TEST_PATH exists."
else
    log_result "FAILURE: $TEST_PATH does not exist."
fi

# Cloud-Specific Metadata Test
log_result "\n[TEST 9] Cloud-Specific Metadata Test"
log_result "Checking instance metadata service (IMDSv2)."
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
if [ -n "$INSTANCE_ID" ]; then
    log_result "SUCCESS: Instance ID retrieved from IMDSv2: $INSTANCE_ID"
else
    log_result "FAILURE: Unable to retrieve Instance ID from IMDSv2."
fi

# AWS CLI v2 Test
log_result "\n[TEST 10] AWS CLI v2 Test"
if aws --version >/dev/null 2>&1; then
    CLI_VERSION=$(aws --version | awk '{print $1}')
    log_result "SUCCESS: AWS CLI is installed. Version: $CLI_VERSION"
else
    log_result "FAILURE: AWS CLI is not installed or not functioning."
fi

# SSM Agent Test
log_result "\n[TEST 11] Checking SSM Agent Installation and Version"

# Check if the SSM Agent is installed via Snap
if sudo snap list amazon-ssm-agent >/dev/null 2>&1; then
log_result "SSM Agent is installed via Snap."

# Get the SSM Agent version using Snap
SSM_VERSION=$(sudo snap list amazon-ssm-agent | awk '/amazon-ssm-agent/ {print $2}')
if [ -n "$SSM_VERSION" ]; then
    log_result "SSM Agent version: $SSM_VERSION"
else
    log_result "Unable to determine the SSM Agent version."
fi

# Check if the SSM Agent service is running
SSM_STATUS=$(sudo systemctl is-active snap.amazon-ssm-agent.amazon-ssm-agent.service)
if [ "$SSM_STATUS" = "active" ]; then
    log_result "SSM Agent is running."
else
    log_result "SSM Agent is installed but not running. Status: $SSM_STATUS"
fi
else
    log_result "SSM Agent is not installed via Snap on this instance."
fi

# CloudWatch Agent Test
log_result "\n[TEST 12] CloudWatch Agent Test"
if sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a status >/dev/null 2>&1; then
    CLOUDWATCH_STATUS=$(sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a status)
    log_result "SUCCESS: CloudWatch Agent is running.\n$CLOUDWATCH_STATUS"
else
    log_result "FAILURE: CloudWatch Agent is not running."
fi

# CrowdStrike Falcon Sensor Test
log_result "\n[TEST 13] CrowdStrike Falcon Sensor Test"
if systemctl is-active falcon-sensor >/dev/null 2>&1; then
    log_result "SUCCESS: CrowdStrike Falcon Sensor process is running."
else
    log_result "FAILURE: CrowdStrike Falcon Sensor process is not running."
fi

# Rapid7 Agent Test
log_result "\n[TEST 14] Ra[pi7 Agent Test"
if systemctl is-active ir_agent >/dev/null 2>&1; then
    log_result "SUCCESS: Rapid7 Agent process is running."
else
    log_result "FAILURE: Rapid7 Agent process is not running."
fi

# Update and Patch Test
log_result "\n[TEST 15] Update and Patch Test"
log_result "Checking for available updates."
sudo apt update -y && sudo apt upgrade -y | tee -a $LOG_FILE

# Checking running services
log_result "\n[TEST 16] Running Services Test"
log_result "Checking running services."
systemctl list-units --type=service --state=running | tee -a $LOG_FILE

log_result "\nAll tests completed. Review results in $LOG_FILE."

# Reminder for reboot test
log_result "\nNOTE: For a reboot test, manually run: sudo reboot."
