#!/bin/bash
# Base script for testing connectivity.
# Option 01: Copy from S3 Bucket to Node.
# aws s3 cp s3://custom-imagebuilder-bucket/paradise-scripts/test-connections.sh test-connections.sh
# Change permissions: sudo chmod +x test-connections.sh

# Option 02: Manual constructing the file:sudo chmod
# Create a new file: sudo nano test-connections.sh
# Change permissions: sudo chmod +x test-connections.sh
# Run with: sudo ./test-connections.sh

# Uncomment set -x for debug
# set -x

# Initialize flag
FAILURE_FOUND=false
# Set the timeout duration in seconds
TIMEOUT_DURATION=1

LOG_FILE="/var/log/connections-test-results.log"
echo "Starting NODE Tests - $(date)" > $LOG_FILE

# Function to log results
log_result() {
    echo -e "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a $LOG_FILE
}

# EC2 Instance Connectivity Test
HUP_A="10.232.40.112"
HUP_B="10.232.40.114"
HUP_C="10.232.40.116"
BATCH_SERVER="10.232.41.182"
ACC_BATCH_SERVER="10.233.65.187"
TCP_PORT="22"
TCP_PORT_BATCH_SERVER="18080"

# RDS Instance Connectivity Test
RDS_PARADISE_PROD="prod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com"
# RDS_PARADISE_ACC="acc-oracle.cyccou1ric1l.eu-west-1.rds.amazonaws.com"
# RDS_PARADISE_TEST="test-oracle.cyccou1ric1l.eu-west-1.rds.amazonaws.com"
RDS_PORT="1521"

check_node_dns() {
    local target=$1
    local description=$2

    log_result "Checking DNS resolution for $(echo -e "$description ($target)")."
    if ! dig -x $target +short >/dev/null 2>&1; then
        log_result "FAILURE: DNS resolution failed for $(echo -e "$description ($target)")."
        FAILURE_FOUND=true
    else
        log_result "SUCCESS: DNS resolution for $(echo -e "$description ($target)") is working."
    fi
    echo
}

check_rds_dns() {
    local target=$1
    local description=$2

    log_result "Checking DNS resolution for $(echo -e "$description ($target)")."
    if ! dig $target +short >/dev/null 2>&1; then
        log_result "FAILURE: DNS resolution failed for $(echo -e "$description ($target)")."
        FAILURE_FOUND=true
    else
        log_result "SUCCESS: DNS resolution for $(echo -e "$description ($target)") is working."
        log_result "The IP-address for $description is $(dig "$target" +short)"
    fi
    echo
}

check_connectivity() {
    local target=$1
    local port=$2
    local description=$3

    log_result "Testing connectivity to $(echo -e "$description ($target)") on port $port."
    if timeout $TIMEOUT_DURATION nc -zv $target $port >/dev/null 2>&1; then
        log_result "SUCCESS: $(echo -e "$description ($target)") is reachable on port $port."
    else
        log_result "FAILURE: $(echo -e "$description ($target)") is not reachable on port $port."
        FAILURE_FOUND=true
    fi
    echo
}

check_node_dns $HUP_A "HUP-A"
check_connectivity $HUP_A $TCP_PORT "HUP-A"

check_node_dns $HUP_B "HUP-B"
check_connectivity $HUP_B $TCP_PORT "HUP-B"

check_node_dns $HUP_C "HUP-C"
check_connectivity $HUP_C $TCP_PORT "HUP-C"

check_node_dns $BATCH_SERVER "BATCH-SERVER"
check_connectivity $BATCH_SERVER $TCP_PORT_BATCH_SERVER "BATCH-SERVER"

check_node_dns $ACC_BATCH_SERVER "ACC-BATCH-SERVER"
check_connectivity $ACC_BATCH_SERVER $TCP_PORT_BATCH_SERVER "ACC-BATCH-SERVER"

check_rds_dns $RDS_PARADISE_PROD "PARADISE-PROD-RDS"
check_connectivity $RDS_PARADISE_PROD $RDS_PORT "PARADISE-PROD-RDS"

# check_rds_dns $RDS_PARADISE_ACC "PARADISE-ACC-RDS"
# check_connectivity $RDS_PARADISE_ACC $RDS_PORT "PARADISE-ACC-RDS"

# check_rds_dns $RDS_PARADISE_TEST "PARADISE-TEST-RDS"
# check_connectivity $RDS_PARADISE_TEST $RDS_PORT "PARADISE-TEST-RDS"

log_result "All tests completed. Review results in $LOG_FILE."

if [ "$FAILURE_FOUND" = true ]; then
    log_result "FAILURE: Some tests did not pass. Please review the failures and address them."
else
    log_result "SUCCESS: All tests passed successfully."
fi
echo
