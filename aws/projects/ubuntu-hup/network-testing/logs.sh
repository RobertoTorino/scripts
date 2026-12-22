root@ip-10-232-40-112:~# sudo ./test-connections.sh
2024-12-05 19:10:31 -
[TEST 01] DNS Resolution Test Prod Account
2024-12-05 19:10:31 - Checking DNS resolution for 10.232.40.112
2024-12-05 19:10:31 - SUCCESS: DNS resolution is working.

2024-12-05 19:10:31 -
[TEST 02] EC2 Connectivity Test Prod Account
2024-12-05 19:10:31 - Testing connectivity to EC2 instance 10.232.40.112 on port 22
2024-12-05 19:10:31 - FAILURE: HUP-A instance is not reachable on port 22.
2024-12-05 19:10:31 - Skipping to next test due to failure in EC2 Connectivity Test.


2024-12-05 19:10:31 -
[TEST 03] DNS Resolution Test Prod Account
2024-12-05 19:10:31 - Checking DNS resolution for 10.232.40.114
2024-12-05 19:10:31 - SUCCESS: DNS resolution is working.

2024-12-05 19:10:31 -
[TEST 04] EC2 Connectivity Test Prod Account
2024-12-05 19:10:31 - Testing connectivity to EC2 instance 10.232.40.114 on port 22
2024-12-05 19:10:32 - SUCCESS: HUP-B instance is reachable on port 22.

2024-12-05 19:10:32 -
[TEST 05] DNS Resolution Test Prod Account
2024-12-05 19:10:32 - Checking DNS resolution for 10.232.40.116
2024-12-05 19:10:32 - SUCCESS: DNS resolution is working.

2024-12-05 19:10:32 -
[TEST 06] EC2 Connectivity Test Prod Account
2024-12-05 19:10:32 - Testing connectivity to EC2 instance 10.232.40.116 on port 22
2024-12-05 19:10:33 - SUCCESS: HUP-C instance is reachable on port 22.

2024-12-05 19:10:34 -
[TEST 07] DNS Resolution Test Prod Account
2024-12-05 19:10:34 - Checking DNS resolution for 110.232.41.81
2024-12-05 19:10:34 - FAILURE: DNS resolution failed for 110.232.41.81.
2024-12-05 19:10:34 - Skipping to next test due to failure in DNS Resolution Test.


2024-12-05 19:10:34 -
[TEST 08] RDP Connectivity Test Prod Account
2024-12-05 19:10:34 - Testing connectivity to RDP instance 110.232.41.81
2024-12-05 19:10:47 - FAILURE: RDP instance is not reachable with ping.
2024-12-05 19:10:47 - Skipping to next test due to failure in RDP Connectivity Test.


2024-12-05 19:10:47 -
[TEST 09] DNS Resolution Test Prod Account
2024-12-05 19:10:47 - Checking DNS resolution for 10.232.41.182
2024-12-05 19:10:47 - SUCCESS: DNS resolution is working.

2024-12-05 19:10:47 -
[TEST 10] EC2 Connectivity Test Prod Account
2024-12-05 19:10:47 - Testing connectivity to EC2 instance 10.232.41.182.
2024-12-05 19:10:50 - SUCCESS: BATCH-SERVER instance is reachable.

2024-12-05 19:10:50 -
[TEST 11] DNS Resolution Test Non-Prod Account
2024-12-05 19:10:50 - Checking DNS resolution for 10.233.65.62
2024-12-05 19:10:50 - FAILURE: DNS resolution failed for 10.233.65.62.
2024-12-05 19:10:50 - Skipping to next test due to failure in DNS Resolution Test.


2024-12-05 19:10:50 -
[TEST 12] EC2 Connectivity Test Non-Prod Account
2024-12-05 19:10:50 - Testing connectivity to EC2 instance 10.233.65.62.
2024-12-05 19:11:03 - FAILURE: ACC-RDP instance is not reachable with ping.
2024-12-05 19:11:03 - Skipping to next test due to failure in EC2 Connectivity Test.


2024-12-05 19:11:03 -
[TEST 13] DNS Resolution Test Non-Prod Account
2024-12-05 19:11:03 - Checking DNS resolution for 10.233.65.187
2024-12-05 19:11:03 - FAILURE: DNS resolution failed for 10.233.65.187.
2024-12-05 19:11:03 - Skipping to next test due to failure in DNS Resolution Test.


2024-12-05 19:11:03 -
[TEST 14] EC2 Connectivity Test Non-Prod Account
2024-12-05 19:11:03 - Testing connectivity to EC2 instance 10.233.65.187
2024-12-05 19:11:06 - SUCCESS: ACC-BATCH-SERVER instance is reachable.

2024-12-05 19:11:06 -
[TEST 15] DNS Resolution Test Prod Account
2024-12-05 19:11:06 - Checking DNS resolution for prod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com
2024-12-05 19:11:06 - SUCCESS: DNS resolution is working.

2024-12-05 19:11:06 -
[TEST 16] RDS Connectivity Test Prod Account
2024-12-05 19:11:06 - Testing connectivity to RDS instance prod-oracle.c1ua0oc3ggpg.eu-west-1.rds.amazonaws.com on port 1521
2024-12-05 19:11:06 - FAILURE: RDS_PARADISE_PROD is not reachable on port 1521.
2024-12-05 19:11:06 - Skipping to next test due to failure in RDS Connectivity Test.


2024-12-05 19:11:06 -
[TEST 17] DNS Resolution Test Non-Prod Account
2024-12-05 19:11:06 - Checking DNS resolution for acc-oracle.cyccou1ric1l.eu-west-1.rds.amazonaws.com
2024-12-05 19:11:06 - SUCCESS: DNS resolution is working.

2024-12-05 19:11:06 -
[TEST 18] RDS Connectivity Test Non-Prod Account
2024-12-05 19:11:06 - Testing connectivity to RDS instance acc-oracle.cyccou1ric1l.eu-west-1.rds.amazonaws.com port 1521
2024-12-05 19:11:07 - SUCCESS: RDS_PARADISE_ACC is reachable on port 1521.

2024-12-05 19:11:07 -
[TEST 19] DNS Resolution Test Non-Prod Account
2024-12-05 19:11:07 - Checking DNS resolution for test-oracle.cyccou1ric1l.eu-west-1.rds.amazonaws.com
2024-12-05 19:11:07 - SUCCESS: DNS resolution is working.

2024-12-05 19:11:07 -
[TEST 20] RDS Connectivity Test Non-Prod Account
2024-12-05 19:11:07 - Testing connectivity to RDS instance test-oracle.cyccou1ric1l.eu-west-1.rds.amazonaws.com on port 1521
2024-12-05 19:11:08 - SUCCESS: RDS_PARADISE_TEST is reachable on port 1521.

2024-12-05 19:11:08 -
All tests completed. Review results in test-connections-results.log.

2024-12-05 19:11:08 - FAILURE: Some tests did not pass. Please review the failures and address them.
