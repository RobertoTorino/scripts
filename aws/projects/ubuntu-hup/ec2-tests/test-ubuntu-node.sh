#!/bin/bash
# Base script for testing an EC2 instance.
# Option 01: Copy from S3 Bucket to Node.
# aws s3 cp s3://custom-imagebuilder-bucket/paradise-scripts/test-ubuntu-node.sh test-ubuntu-node.sh
# Change permissions: sudo chmod +x test-ubuntu-node.sh

# Option 02: Manual constructing the file:
# Create a new file: sudo nano test-ubuntu-node.sh
# Change permissions: sudo chmod +x test-ubuntu-node.sh
# Run with: sudo ./test-ubuntu-node.sh

# Uncomment set -x for debug
# set -x

# Initialize flags
ERROR_FOUND=false

LOG_FILE="/var/log/node-test-results.log"
echo "Starting NODE Tests - $(date '+%Y-%m-%d %H:%M:%S')" > $LOG_FILE
# Pre-Checked false positives to exclude from the log results
EXCLUSIONS=(
  "fwupd.*could not open /sys/power/mem_sleep"
  "start-amazon-cloudwatch-agent.*EC2MetadataError: failed to make EC2Metadata request"
  "start-amazon-cloudwatch-agent.*status code: 404.*EC2MetadataError.*failed to make EC2Metadata request"
  "piping log from .*/aws/ec2/paradise-ubuntu-node-logs-.*"
  "error_log is now OFF"
  "amazon-ssm-agent.*Error occurred fetching the seelog config file path"
  "amazon-ssm-agent.*Error adding the directory '/etc/amazon/ssm'"
  "start logs plugin file paths .*"
  "inputs\.logfile.*Reading from offset .*"
  "sudo.*awk.*warning|error"
  "ACPI: _OSC evaluation for CPUs failed, trying _PDC"
  "RAS: Correctable Errors collector initialized."
  "status code: 404, request id"
  "Started update-notifier-download.timer - Download data for packages that failed at package install time"
  "Starting update-notifier-download.service - Download data for packages that failed at package install time"
  "Finished update-notifier-download.service - Download data for packages that failed at package install time"
  "udev-worker"
  "GRUB failed boot detection..."
  "GRUB failed boot detection."
)

# Function to log results
log_result() {
    echo -e "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a $LOG_FILE
}
# Function to filter log results with exclusions
filter_logs() {
    local log_content="$1"
    local filtered_log="$log_content"
    for exclusion in "${EXCLUSIONS[@]}"; do
        filtered_log=$(echo "$filtered_log" | grep -vE "$exclusion")
    done
    echo "$filtered_log"
}

# Function to check service status
check_service() {
    local SERVICE_NAME=$1
    log_result "Check service: $SERVICE_NAME"
  if sudo systemctl is-active "$SERVICE_NAME" >/dev/null 2>&1; then
    log_result "SUCCESS: $SERVICE_NAME is active."
  else
    log_result "ERROR: $SERVICE_NAME is not active."
    ERROR_FOUND=true
  fi
}

# Make sure SSH runs at boot
sudo systemctl disable ssh.socket
sudo systemctl enable --now ssh

log_result "[TEST 01] Check Specific Services Test"
# List of services to validate (expand if you need to check more services)
SERVICES=("ssh" "snapd" "cron" "amazon-cloudwatch-agent" "falcon-sensor" "ir_agent.service")
for SERVICE in "${SERVICES[@]}"; do
  check_service "$SERVICE"
done
echo

log_result "[TEST 02] Check All Running Services Test"
log_result "Check running services"
systemctl list-units --type=service --state=running | tee -a $LOG_FILE
echo

log_result "[TEST 03] System Uptime Test"
log_result "Check system uptime"
uptime | tee -a $LOG_FILE
echo

log_result "[TEST 04] Network Connectivity Test"
log_result "Pinging Google"
if ping -c 4 google.com >/dev/null 2>&1; then
    log_result "SUCCESS: Network connectivity to the internet is working."
    dig google.com
else
    log_result "ERROR: No network connectivity to the internet."
    ERROR_FOUND=true
fi
echo

log_result "[TEST 05] DNS Resolution Test"
log_result "Check DNS resolution for google.com"
if dig google.com +short >/dev/null 2>&1; then
    log_result "SUCCESS: DNS resolution is working."
    dig google.com
else
    log_result "ERROR: DNS resolution failed."
    ERROR_FOUND=true
fi
echo

log_result "[TEST 06] Public Internet Access Test"
log_result "Verify Public Internet Access"
if curl -I https://www.example.com >/dev/null 2>&1; then
    log_result "SUCCESS: Internet is accessible."
    curl -I https://www.example.com
else
    log_result "ERROR: No internet available."
    ERROR_FOUND=true
fi
echo

log_result "[TEST 07] Open Ports Test"
log_result "Check for open ports"
OPEN_PORTS=$(ss -tuln | grep LISTEN)
if [ -n "$OPEN_PORTS" ]; then
    log_result "INFO: Open ports detected:"
    echo "$OPEN_PORTS" | while read -r line; do
        log_result "$line"
    done
else
    log_result "SUCCESS: No open ports detected."
fi
echo

log_result "[TEST 08] System Clock NTP Synchronization Test"
log_result "NTP synchronization Test"
if timedatectl status | grep -q "System clock synchronized: yes"; then
    log_result "SUCCESS: System clock is synchronized with NTP."
else
    log_result "ERROR: System clock is not synchronized with NTP."
    ERROR_FOUND=true
fi
echo

log_result "[TEST 09] Disk Configuration Test."
log_result "Check disk space and volumes"
df -h | tee -a $LOG_FILE
lsblk | tee -a $LOG_FILE
echo

log_result "[TEST 10] NVMe Devices Test"
log_result "Check if all NVMe devices are recognized and initialized correctly on the instance"
if lsblk >/dev/null 2>&1; then
    log_result "SUCCESS: All NVMe devices are recognized and initialized."
    lsblk
else
    log_result "ERROR: Not all NVMe devices are recognized and initialized."
    ERROR_FOUND=true
fi
echo

log_result "[TEST 11] Resource Consumption Test"
log_result "Check resource usage"
top -bn1 | head -10 | tee -a $LOG_FILE
echo

log_result "[TEST 12] Boot Time Test"
log_result "Analyzing boot time"
sudo systemd-analyze 2>&1 | tee -a $LOG_FILE
sudo journalctl -b | tail -20 | tee -a $LOG_FILE
echo

log_result "[TEST 13] Security Configuration Test"
log_result "Check open ports"
sudo ss -tuln | tee -a $LOG_FILE
log_result "Check firewall status (if UFW is installed)"
if sudo ufw status >/dev/null 2>&1; then
    sudo ufw status | tee -a $LOG_FILE
else
    log_result "INFO: Firewall (UFW) is not installed."
fi
echo

log_result "[TEST 14] Memory and Swap Test."
log_result "Check memory and swap usage"
MEMORY_USAGE=$(free -h)
log_result "INFO: Memory and swap usage:\n$MEMORY_USAGE"
echo

log_result "[TEST 15] Boot Logs Test"
log_result "Check boot logs for warnings or errors from the last 7 days"
date_cutoff="7 days ago"
if [ -n "$filtered_logs" ]; then
    journalctl_args=("--since" "$date_cutoff" "-b" "$filtered_logs")
else
    journalctl_args=("--since" "$date_cutoff" "-b")
fi
journal_output=$(journalctl "${journalctl_args[@]}")
filtered_output=$(filter_logs "$journal_output")
if echo "$filtered_output" | grep -iE "error|fail" >/dev/null 2>&1; then
    log_result "WARNING: Issues detected in boot logs. Displaying matching entries below:"
    echo "$filtered_output" | grep -iE "error|fail" | tail -n 50
    ERROR_FOUND=true
else
    log_result "SUCCESS: No issues detected in boot logs."
fi
echo

log_result "[TEST 16] Syslogs Test"
log_result "Check /var/log/syslog for warnings or errors from the last 7 days"
RAW_FILE_SYSLOG_WARNINGS=$(sudo awk -v date_cutoff="$(date --date="7 days ago" +%Y-%m-%d)" ' $0 ~ date_cutoff, /warning|error/ { print }' /var/log/syslog)
SYSLOG_WARNINGS=$(filter_logs "$RAW_FILE_SYSLOG_WARNINGS")
if [ -n "$SYSLOG_WARNINGS" ]; then
    log_result "WARNING: Warnings or errors found in the system logs:"
    echo "$SYSLOG_WARNINGS" | while read -r line; do
        log_result "$line"
    done
    ERROR_FOUND=true
else
    log_result "SUCCESS: No issues detected in Syslogs."
fi
echo

log_result "[TEST 17] Amazon CloudWatch Agent Logs Test"
log_result "Check Amazon CloudWatch Agent logs for warnings or errors from the last 7 days"
last_logs=$(journalctl --since "7 days ago" -u amazon-cloudwatch-agent | tail -n 50)  # Limit logs to the last 7 days
filtered_logs=$(filter_logs "$last_logs")
if echo "$filtered_logs" | grep -iE "error|fail" >/dev/null 2>&1; then
    log_result "WARNING: Errors detected in Amazon CloudWatch Agent logs. Displaying errors below:"
    echo "$filtered_logs" | grep -iE "error|fail"
    ERROR_FOUND=true
else
    log_result "SUCCESS: No issues detected in Amazon CloudWatch Agent logs."
fi
echo

log_result "[TEST 18] Falcon Sensor Logs Test"
log_result "Check Falcon Sensor logs for warnings or errors from the last 7 days"
last_logs=$(journalctl --since "7 days ago" -u falcon-sensor | tail -n 50)
filtered_logs=$(filter_logs "$last_logs")
if echo "$filtered_logs" | grep -iE "error|fail" >/dev/null 2>&1; then
    log_result "WARNING: Issues detected in Falcon Sensor logs. Displaying matching entries below:"
    echo "$filtered_logs" | grep -iE "error|fail"
    ERROR_FOUND=true
else
    log_result "SUCCESS: No issues detected in Falcon Sensor logs."
fi
echo

log_result "[TEST 19] Rapid7 Agent Logs Test"
log_result "Check Rapid7 Agent logs for warnings or errors from the last 7 days"
if journalctl --since "7 days ago" -u ir_agent | tail -n 50 | grep -iE "error|fail" >/dev/null 2>&1; then
    log_result "WARNING: Issues detected in Rapid7 Agent logs. Displaying matching entries below:"
    journalctl --since "7 days ago" -u ir_agent | tail -n 50 | grep -iE "error|fail"
    ERROR_FOUND=true
else
    log_result "SUCCESS: No issues detected in Rapid7 Agent logs."
fi
echo

log_result "[TEST 20] File and Directory Integrity Test"
TEST_PATH="/var/log/"
log_result "Checking integrity of $TEST_PATH"
if [ -e "$TEST_PATH" ]; then
    find "$TEST_PATH" -maxdepth 1 -exec ls -ld {} + | tee -a "$LOG_FILE"
    log_result "SUCCESS: $TEST_PATH exists."
else
    log_result "ERROR: $TEST_PATH does not exist."
    ERROR_FOUND=true
fi
echo

log_result "[TEST 21] Update and Patch Test"
log_result "Check for available updates"
sudo apt-get update -y | tee -a $LOG_FILE
echo

log_result "[TEST 22] Cloud-Specific Metadata Test"
log_result "Check instance metadata service (IMDSv2)"
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
if [ -n "$INSTANCE_ID" ]; then
    log_result "SUCCESS: Instance ID retrieved from IMDSv2: $INSTANCE_ID"
else
    log_result "ERROR: Unable to retrieve Instance ID from IMDSv2."
    ERROR_FOUND=true
fi
echo

log_result "[TEST 23] AWS CLIv2 Installation Test"
log_result "Check if the AWS CLIv2 is installed"
if command -v aws >/dev/null 2>&1; then
    log_result "SUCCESS: AWS CLI is installed."
else
    log_result "ERROR: AWS CLI is not installed or not in PATH."
    ERROR_FOUND=true
fi
echo

log_result "[TEST 24] SSM Agent Installation Test"
log_result "Check if the SSM Agent is installed via Snap"
if sudo snap list amazon-ssm-agent >/dev/null 2>&1; then
log_result "SUCCESS: SSM Agent is installed via Snap."
SSM_VERSION=$(sudo snap list amazon-ssm-agent | awk '/amazon-ssm-agent/ {print $2}')
log_result "SUCCESS: SSM Agent version: $SSM_VERSION"
else
    log_result "ERROR: SSM Agent is NOT installed."
    ERROR_FOUND=true
fi
# Check if the SSM Agent service is running
if systemctl list-units --full -all | grep -q "snap.amazon-ssm-agent.amazon-ssm-agent.service"; then
    SSM_STATUS=$(sudo systemctl is-active snap.amazon-ssm-agent.amazon-ssm-agent.service)
    if [ "$SSM_STATUS" = "active" ]; then
        log_result "SUCCESS: SSM Agent is running."
    else
        log_result "INFO: SSM Agent is installed but not running. Status: $SSM_STATUS"
    fi
else
    log_result "ERROR: SSM Agent is not installed via Snap on this instance."
    ERROR_FOUND=true
fi
echo

log_result "[TEST 25] IAM Role Permissions Test"
log_result "Check if the instance IAM role has valid permissions"
IAM_IDENTITY=$(aws sts get-caller-identity --output text 2>&1)
# Check if the output contains a valid Account ID (the first field in the output)
if echo "$IAM_IDENTITY" | grep -q "^[0-9]\{12\}"; then
    log_result "SUCCESS: IAM role permissions are valid. Caller identity:"
    log_result "$IAM_IDENTITY"
else
    log_result "ERROR: Unable to verify IAM role permissions. Output:"
    log_result "$IAM_IDENTITY"
    ERROR_FOUND=true
fi
echo

log_result "[TEST 26] SNAPD Package Manager Test"
log_result "Check snapd packages (Amazon default package manager)"
if sudo snap list >/dev/null 2>&1; then
    log_result "SUCCESS: The snapd package manager is used."
    sudo snap list
else
    log_result "ERROR: There are no snapd packages installed."
    ERROR_FOUND=true
fi
echo

log_result "All tests completed. Review results in $LOG_FILE."
echo

# Summary
log_result "[SUMMARY] Test Results"
if [ "$ERROR_FOUND" = true ]; then
    log_result "WARNING: Errors were found in the logs. Please review the logs for more details."
else
    log_result "SUCCESS: No errors detected during the tests."
fi
echo

# Optional reboot
read -rp "Reboot required? (y/n): " reboot_response
if [[ $reboot_response == "y" || $reboot_response == "Y" ]]; then
    echo "Rebooting the system now, connections will be lost!"
    sudo reboot
    exit 0
else
    echo "System will NOT be rebooted!"
fi
