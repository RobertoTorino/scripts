#!/bin/bash
# Base script for testing connectivity.
# Create a new file: sudo nano test-connections.sh
# Change permissions: sudo chmod +x test-connections.sh
# Run with: sudo ./test-connections.sh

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
EC2_PORT="22"

# RDS Instance Connectivity Test
RDS_PARADISE_PROD="prod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com"
RDS_PARADISE_ACC="acc-oracle.cyccou1ric1l.eu-west-1.rds.amazonaws.com"
RDS_PARADISE_TEST="test-oracle.cyccou1ric1l.eu-west-1.rds.amazonaws.com"
RDS_PORT="1521"

log_result "[TEST 01] DNS Resolution Test HUP-A - Paradise Prod Account"
log_result "Checking DNS resolution for $HUP_A"
if ! nslookup $HUP_A >/dev/null 2>&1; then
    log_result "FAILURE: DNS resolution failed for $HUP_A."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in DNS Resolution Test."
    echo
else
    log_result "SUCCESS: DNS resolution is working."
fi
echo

log_result "[TEST 02] EC2 Connectivity Test HUP-A - Paradise Prod Account"
log_result "Testing connectivity to EC2 instance $HUP_A on port $EC2_PORT"
if timeout $TIMEOUT_DURATION nc -zv $HUP_A $EC2_PORT >/dev/null 2>&1; then
    log_result "FAILURE: HUP-A instance is not reachable on port $EC2_PORT."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in EC2 Connectivity Test."
else
    log_result "SUCCESS: HUP-A instance is listening and reachable on port $EC2_PORT."
fi
echo

log_result "[TEST 03] DNS Resolution Test HUP-B - Paradise Prod Account"
log_result "Checking DNS resolution for $HUP_B"
if ! nslookup $HUP_B >/dev/null 2>&1; then
    log_result "FAILURE: DNS resolution failed for $HUP_B."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in DNS Resolution Test."
else
    log_result "SUCCESS: DNS resolution is working."
fi
echo

log_result "[TEST 04] EC2 Connectivity Test HUP-B - Paradise Prod Account"
log_result "Testing connectivity to EC2 instance $HUP_B on port $EC2_PORT"
if timeout $TIMEOUT_DURATION nc -zv $HUP_B $EC2_PORT >/dev/null 2>&1; then
    log_result "FAILURE: HUP-B instance is not reachable on port $EC2_PORT."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in EC2 Connectivity Test."
else
    log_result "SUCCESS: HUP-B instance is listening and reachable on port $EC2_PORT."
fi
echo

log_result "[TEST 05] DNS Resolution Test HUP-C - Paradise Prod Account"
log_result "Checking DNS resolution for $HUP_C"
if ! nslookup $HUP_C >/dev/null 2>&1; then
    log_result "FAILURE: DNS resolution failed for $HUP_C."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in DNS Resolution Test."
else
    log_result "SUCCESS: DNS resolution is working."
fi
echo

log_result "[TEST 06] EC2 Connectivity Test HUP-C - Paradise Prod Account"
log_result "Testing connectivity to EC2 instance $HUP_C on port $EC2_PORT"
if timeout $TIMEOUT_DURATION nc -zv $HUP_C $EC2_PORT >/dev/null 2>&1; then
    log_result "FAILURE: HUP-C instance is not reachable on port $EC2_PORT."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in EC2 Connectivity Test."
else
    log_result "SUCCESS: HUP-C instance is listening and reachable on port $EC2_PORT."
fi
echo

log_result "[TEST 07] DNS Resolution Test BATCH-SERVER - Paradise Prod Account"
log_result "Checking DNS resolution for $BATCH_SERVER"
if ! nslookup $BATCH_SERVER >/dev/null 2>&1; then
    log_result "FAILURE: DNS resolution failed for $BATCH_SERVER."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in DNS Resolution Test."
else
    log_result "SUCCESS: DNS resolution is working."
fi
echo

log_result "[TEST 08] EC2 Connectivity Test BATCH-SERVER - Paradise Prod Account"
log_result "Testing connectivity to EC2 instance $BATCH_SERVER."
if ! ping -c 4 $BATCH_SERVER >/dev/null 2>&1; then
    log_result "FAILURE: BATCH-SERVER instance is not reachable with ICMP (ping)."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in EC2 Connectivity Test."
else
    log_result "SUCCESS: BATCH-SERVER instance is reachable."
fi
echo

log_result "[TEST 09] DNS Resolution Test ACC-BATCH-SERVER - Paradise Non-Prod Account"
log_result "Checking DNS resolution for $ACC_BATCH_SERVER"
if ! nslookup $ACC_BATCH_SERVER >/dev/null 2>&1; then
    log_result "FAILURE: DNS resolution failed for $ACC_BATCH_SERVER."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in DNS Resolution Test."
else
    log_result "SUCCESS: DNS resolution is working."
fi
echo

log_result "[TEST 10] EC2 Connectivity Test ACC-BATCH-SERVER - Paradise Non-Prod Account"
log_result "Testing connectivity to EC2 instance $ACC_BATCH_SERVER"
if ! ping -c 4 $ACC_BATCH_SERVER >/dev/null 2>&1; then
    log_result "FAILURE: ACC-BATCH-SERVER instance is not reachable with ICMP (ping)."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in EC2 Connectivity Test."
else
    log_result "SUCCESS: ACC-BATCH-SERVER instance is reachable."
fi
echo

log_result "[TEST 11] DNS Resolution Test PARADISE-PROD-RDS - Paradise Prod Account"
log_result "Checking DNS resolution for $RDS_PARADISE_PROD"
if ! nslookup $RDS_PARADISE_PROD >/dev/null 2>&1; then
    log_result "FAILURE: DNS resolution failed for $RDS_PARADISE_PROD."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in DNS Resolution Test."
else
    log_result "SUCCESS: DNS resolution is working."
fi
echo

log_result "[TEST 12] RDS Connectivity Test PARADISE-PROD-RDS - Paradise Prod Account"
log_result "Testing connectivity to RDS $RDS_PARADISE_PROD on port $RDS_PORT"
if timeout $TIMEOUT_DURATION nc -zv $RDS_PARADISE_PROD $RDS_PORT >/dev/null 2>&1; then
    log_result "FAILURE: RDS_PARADISE_PROD is not reachable on port $RDS_PORT."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in RDS Connectivity Test."
else
    log_result "SUCCESS: RDS_PARADISE_PROD is reachable on port $RDS_PORT."
fi
echo

log_result "[TEST 13] DNS Resolution Test PARADISE-ACC-RDS - Paradise Non-Prod Account"
log_result "Checking DNS resolution for $RDS_PARADISE_ACC"
if ! nslookup $RDS_PARADISE_ACC >/dev/null 2>&1; then
    log_result "FAILURE: DNS resolution failed for $RDS_PARADISE_ACC."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in DNS Resolution Test."
else
    log_result "SUCCESS: DNS resolution is working."
fi
echo

log_result "[TEST 14] RDS Connectivity Test PARADISE-ACC-RDS - Paradise Non-Prod Account"
log_result "Testing connectivity to RDS $RDS_PARADISE_ACC port $RDS_PORT"
if timeout $TIMEOUT_DURATION nc -zv $RDS_PARADISE_ACC $RDS_PORT >/dev/null 2>&1; then
    log_result "FAILURE: RDS_PARADISE_ACC is not reachable on port $RDS_PORT."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in RDS Connectivity Test."
else
    log_result "SUCCESS: RDS_PARADISE_ACC is reachable on port $RDS_PORT."
fi
echo

log_result "[TEST 15] DNS Resolution Test PARADISE-TEST-RDS - Paradise Non-Prod Account"
log_result "Checking DNS resolution for $RDS_PARADISE_TEST"
if ! nslookup $RDS_PARADISE_TEST >/dev/null 2>&1; then
    log_result "FAILURE: DNS resolution failed for $RDS_PARADISE_TEST."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in DNS Resolution Test."
else
    log_result "SUCCESS: DNS resolution is working."
fi
echo

log_result "[TEST 16] RDS Connectivity Test PARADISE-TEST-RDS - Paradise Non-Prod Account"
log_result "Testing connectivity to RDS $RDS_PARADISE_TEST on port $RDS_PORT"
if timeout $TIMEOUT_DURATION nc -zv $RDS_PARADISE_TEST $RDS_PORT >/dev/null 2>&1; then
    log_result "FAILURE: RDS_PARADISE_TEST is not reachable on port $RDS_PORT."
    FAILURE_FOUND=true
    log_result "Skipping to next test due to failure in RDS Connectivity Test."
else
    log_result "SUCCESS: RDS_PARADISE_TEST is reachable on port $RDS_PORT."
fi
echo

log_result "All tests completed. Review results in $LOG_FILE."

if [ "$FAILURE_FOUND" = true ]; then
    log_result "FAILURE: Some tests did not pass. Please review the failures and address them."
else
    log_result "SUCCESS: All tests passed successfully."
fi
echo
