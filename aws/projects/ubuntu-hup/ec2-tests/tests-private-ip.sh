#!/bin/sh

alias assume="source assume"
PROFILE="PARADISE-NONPROD-715510619576"
assume $PROFILE

aws ec2 describe-instances \
  --query "Reservations[*].Instances[*].{InstanceID:InstanceId,Name:Tags[?Key=='Name']|[0].Value,PrivateIP:PrivateIpAddress,PublicIP:PublicIpAddress}" \
  --output json

aws rds describe-db-instances \
  --query "DBInstances[?Engine=='oracle'].{DBInstanceIdentifier:DBInstanceIdentifier,Endpoint:Endpoint.Address,Port:Endpoint.Port,Engine:Engine}" \
  --output json

aws rds describe-db-instances \
  --query "DBInstances[].{DBInstanceIdentifier:DBInstanceIdentifier,Endpoint:Endpoint.Address,Port:Endpoint.Port,Engine:Engine}" \
  --output table

# With name
aws rds describe-db-instances \
  --query "DBInstances[].{DBInstanceIdentifier:DBInstanceIdentifier,Endpoint:Endpoint.Address,Port:Endpoint.Port,Engine:Engine,DatabaseName:DBName}" \
  --output table


aws rds describe-db-instances \
  --query "DBInstances[].{DBInstanceIdentifier:DBInstanceIdentifier,Endpoint:Endpoint.Address,Port:Endpoint.Port,Engine:Engine}" \
  --output json

# RDS find private dns name
aws rds describe-db-instances \
  --query "DBInstances[].{DBInstanceIdentifier:DBInstanceIdentifier,PrivateDNSName:Endpoint.Address}" \
  --output table

# with nslookup confirm the DNS resolution and ensure the address resolves to a private IP within your VPC.
nslookup oracle-instance-1.xyz123.eu-west-1.rds.amazonaws.com

# OK DNS resolution confirms:
# - The RDS instance exists.
# - Its DNS name is correctly configured and reachable by the DNS server you queried.
# - The IP address returned by the DNS query is valid.

# How to Test Connectivity After DNS Resolution with nc:
# nc -zv prod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com 1521
# A successful response indicates the port is open and reachable.

# With a Database Client:
# Use your database client (e.g., SQL*Plus for Oracle, psql for PostgreSQL) to attempt a connection with the credentials and endpoint.

# Example for Oracle:
sqlplus user/password@prod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com:1521/SERVICE_NAME
# Traceroute: Use traceroute to debug network routing:
traceroute prod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com


# Connection tests
# DNS Resolution Check:
# Check dns resolving, if nslookup fails, it logs the failure and skips to the next test.
# Connectivity test using nc -zv, checks if the instance is reachable. If a test fails, it logs the failure and skips to the next test.
# This ensures the script doesn't continue with failed tests and moves on to the next test after a failure.
# timeout $TIMEOUT_DURATION is added before nc -zv to limit each test to the specified timeout.
# The script will try each connection (whether via nc or ping) but will stop if it exceeds the set timeout (1 second).

# The nslookup command lets users enter a host name to find the corresponding IP address or DNS record.
# - Confirms if the RDS instance exists.
# - Checks if its DNS name is correctly configured and reachable by the DNS server.
# - Checks if IP address returned by the DNS query is valid.

# The nc -zv command is used with the netcat utility to test the connectivity of a specific port on a remote host.
# -z: Checks if port 22 is open on the host without transferring data.
# -v: Outputs a message about whether the connection succeeded or failed.

aws ec2-instance-connect ssh \
        --instance-id i- \
        --connection-type eice \
        --eice-options endpointId=eice- \
        --os-user ubuntu
