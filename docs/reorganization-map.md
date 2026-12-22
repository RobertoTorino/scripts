# Reorganization map (2026-12-22)

Use `git log --follow <new path>` to see a file's history from before the move.

## Removed (duplicates, empty files, venv)

| Old path | Reason |
|---|---|
| `_resources-list-all/requirements.txt` | empty file |
| `cdk_bootstrap_scripts/cdk-version.txt` | empty file |
| `cdkgo_demo/userdata` | empty file |
| `cloudformation/cloudformation-resourcetype.sh` | empty file |
| `list-all-resources/requirements.txt` | empty file |
| `network-testing/network-test.txt` | empty file |
| `python/bin/Activate.ps1` | python venv artifact |
| `python/bin/activate` | python venv artifact |
| `python/bin/activate.csh` | python venv artifact |
| `python/bin/activate.fish` | python venv artifact |
| `python/bin/macho_dump` | python venv artifact |
| `python/bin/macho_find` | python venv artifact |
| `python/bin/macho_standalone` | python venv artifact |
| `python/bin/pip` | python venv artifact |
| `python/bin/pip3` | python venv artifact |
| `python/bin/pip3.12` | python venv artifact |
| `python/bin/pyi-archive_viewer` | python venv artifact |
| `python/bin/pyi-bindepend` | python venv artifact |
| `python/bin/pyi-grab_version` | python venv artifact |
| `python/bin/pyi-makespec` | python venv artifact |
| `python/bin/pyi-set_version` | python venv artifact |
| `python/bin/pyinstaller` | python venv artifact |
| `python/bin/python` | python venv artifact |
| `python/bin/python3` | python venv artifact |
| `python/bin/python3.12` | python venv artifact |
| `python/pyvenv.cfg` | python venv artifact |
| `resources-list-all/requirements.txt` | empty file |
| `ubuntu/kladblok.txt` | empty file |
| `_account-scripts/sts-get-caller-identity.sh` | identical to `accounts/sts-get-caller-identity.sh` → `aws/accounts-iam/sts-get-caller-identity.sh` |
| `_bucket-scripts/buckets-count.sh` | identical to `buckets/buckets-count.sh` → `aws/s3/buckets-count.sh` |
| `_bucket-scripts/buckets-get-size.sh` | identical to `buckets/buckets-get-size.sh` → `aws/s3/buckets-get-size.sh` |
| `_find_and_chmod.sh` | identical to `find_and_chmod.sh` → `dev-tools/shell/find_and_chmod.sh` |
| `_security-scripts/lambda-exposed-credentials.sh` | identical to `lambda-exposed-credentials.sh` → `aws/security/exposed-secrets/lambda-exposed-credentials.sh` |
| `input/repositories-exposed-credentials.txt` | identical to `_security-scripts/repositories-exposed-credentials.txt` → `_security-scripts/repositories-exposed-credentials.txt` |
| `_security-scripts/scan-repository.sh` | identical to `security/scan-repository.sh` → `aws/security/exposed-secrets/scan-repository.sh` |
| `iam-scripts/aws-when-was-user-created.sh` | identical to `accounts/aws-when-was-user-created.sh` → `aws/accounts-iam/aws-when-was-user-created.sh` |
| `help/_helper-scripts/aws-configure-list.sh` | identical to `aws-configure-list.sh` → `aws/accounts-iam/aws-configure-list.sh` |
| `help/_helper-scripts/aws-ecr.sh` | identical to `aws-ecr.sh` → `aws/ecr/aws-ecr.sh` |
| `aws_costs/get_costs (1).sh` | identical to `aws_costs/get_costs.sh` → `aws/cost-explorer/get_costs.sh` |
| `aws_costs/get_costs (2).sh` | identical to `aws_costs/get_costs.sh` → `aws/cost-explorer/get_costs.sh` |
| `aws_costs/get_costs (3).sh` | identical to `aws_costs/get_costs.sh` → `aws/cost-explorer/get_costs.sh` |
| `aws_costs/get_costs (4).sh` | identical to `aws_costs/get_costs.sh` → `aws/cost-explorer/get_costs.sh` |
| `aws_costs/get_costs (5).sh` | identical to `aws_costs/get_costs.sh` → `aws/cost-explorer/get_costs.sh` |
| `logic_in_progress/backup-daily.sh` | identical to `backup-daily.sh` → `aws/cost-explorer/report-tables/backup-daily.sh` |
| `logic_in_progress/backup-forecast.sh` | identical to `backup-forecast.sh` → `aws/cost-explorer/report-tables/backup-forecast.sh` |
| `logic_in_progress/backup-month.sh` | identical to `backup-month.sh` → `aws/cost-explorer/report-tables/backup-month.sh` |
| `logic_in_progress/backup.sh` | identical to `backup.sh` → `aws/cost-explorer/report-tables/backup.sh` |
| `help/_helper-scripts/boto-core-services-get-all.sh` | identical to `boto-core-services-get-all.sh` → `aws/resources-inventory/boto-core-services-get-all.sh` |
| `buckets/aws-s3-list-size.sh` | identical to `buckets/s3-list-size.sh` → `aws/s3/s3-list-size.sh` |
| `cdk_bootstrap_scripts/s3-lb.sh` | identical to `buckets/s3-lb.sh` → `aws/s3/s3-lb.sh` |
| `cdk_bootstrap_scripts/s3-list-buckets.sh` | identical to `buckets/s3-list-buckets.sh` → `aws/s3/s3-list-buckets.sh` |
| `cdk_bootstrap_scripts/s3-set-sse-AES256.sh` | identical to `buckets/s3-set-sse-AES256.sh` → `aws/s3/s3-set-sse-AES256.sh` |
| `cdk_examples/.snyk` | identical to `security/.snyk` → `security/snyk/.snyk` |
| `logic_in_progress/clear-daily.sh` | identical to `clear-daily.sh` → `aws/cost-explorer/report-tables/clear-daily.sh` |
| `logic_in_progress/clear-forecasted.sh` | identical to `clear-forecasted.sh` → `aws/cost-explorer/report-tables/clear-forecasted.sh` |
| `logic_in_progress/clear-month.sh` | identical to `clear-month.sh` → `aws/cost-explorer/report-tables/clear-month.sh` |
| `logic_in_progress/clear-rules.sh` | identical to `clear-rules.sh` → `aws/cost-explorer/report-tables/clear-rules.sh` |
| `logic_in_progress/clear.sh` | identical to `clear.sh` → `aws/cost-explorer/report-tables/clear.sh` |
| `cloudformation/cloudformation-update-stack.sh` | identical to `cloudformation/update_stack.sh` → `aws/cloudformation/update_stack.sh` |
| `loggroups/count-loggroups-without-retention.sh` | identical to `cloudwatch/count-loggroups-without-retention.sh` → `aws/cloudwatch/logs/count-loggroups-without-retention.sh` |
| `cloudwatch/get-logs3.sh` | identical to `cloudwatch/get-logs.sh` → `aws/cloudwatch/logs/get-logs.sh` |
| `loggroups/log.txt` | identical to `cloudwatch/log.txt` → `aws/cloudwatch/logs/log.txt` |
| `loggroups/loggroups-set-retention-2.sh` | identical to `cloudwatch/loggroups-set-retention-2.sh` → `aws/cloudwatch/logs/loggroups-set-retention-2.sh` |
| `loggroups/loggroups-set-retention.sh` | identical to `cloudwatch/loggroups-set-retention.sh` → `aws/cloudwatch/logs/loggroups-set-retention.sh` |
| `loggroups/set-retention-on-loggroup-policy.json` | identical to `cloudwatch/set-retention-on-loggroup-policy.json` → `aws/cloudwatch/logs/set-retention-on-loggroup-policy.json` |
| `loggroups/set-retention.sh` | identical to `cloudwatch/set-retention.sh` → `aws/cloudwatch/logs/set-retention.sh` |
| `help/_helper-scripts/costs-get.sh` | identical to `costs-get.sh` → `aws/cost-explorer/costs-get.sh` |
| `help/_helper-scripts/count-new-findings.sh` | identical to `count-new-findings.sh` → `aws/security/securityhub/count-new-findings.sh` |
| `describe-network/004-aws-describe-network-interfaces copy.sh` | identical to `securitygroups/004-aws-describe-network-interfaces copy.sh` → `aws/vpc/network-interfaces/aws-describe-network-interfaces-v3.sh` |
| `describe-network/004-aws-describe-network-interfaces.sh` | identical to `securitygroups/004-aws-describe-network-interfaces.sh` → `aws/vpc/network-interfaces/aws-describe-network-interfaces-v2.sh` |
| `describe-network/aws-describe-network-interfaces-jq.sh` | identical to `securitygroups/aws-describe-network-interfaces-jq.sh` → `aws/vpc/network-interfaces/aws-describe-network-interfaces-jq.sh` |
| `describe-network/aws-describe-network-interfaces.sh` | identical to `securitygroups/aws-describe-network-interfaces.sh` → `aws/vpc/network-interfaces/aws-describe-network-interfaces.sh` |
| `help/_helper-scripts/docker-clean.sh` | identical to `docker-clean.sh` → `dev-tools/docker/docker-clean-v2.sh` |
| `logic_in_progress/_empty-output.sh` | identical to `empty-output.sh` → `aws/cost-explorer/report-tables/empty-output.sh` |
| `scripts-to-remove-taskdefinition-in-aws/output/tasks.txt` | identical to `fargate/output/tasks.txt` → `aws/ecs-fargate/output/tasks.txt` |
| `python_scripts/gui/lambda-source/aws.png` | identical to `gui/lambda-source/aws.png` → `python/aws/lambda-gui/aws.png` |
| `help/_helper-scripts/kms-keys-describe.sh` | identical to `kms-keys-describe.sh` → `aws/kms/kms-keys-describe.sh` |
| `help/_helper-scripts/lambda-list-deprecated-runtimes.sh` | identical to `lambda-list-deprecated-runtimes.sh` → `lambda-list-deprecated-runtimes.sh` |
| `help/_helper-scripts/lambdafunctions-list-runtime-memory.sh` | identical to `lambdafunctions-list-runtime-memory.sh` → `aws/lambda/lambdafunctions-list-runtime-memory.sh` |
| `help/_helper-scripts/resources-find-all.sh` | identical to `resources-find-all.sh` → `aws/resources-inventory/resources-find-all.sh` |
| `help/_helper-scripts/resources-find-and-count-all.sh` | identical to `resources-find-and-count-all.sh` → `aws/resources-inventory/resources-find-and-count-all.sh` |
| `help/_helper-scripts/securityhub-count-findings.sh` | identical to `securityhub-count-findings.sh` → `aws/security/securityhub/securityhub-count-findings.sh` |
| `help/_helper-scripts/tags-find-taggable-resources.sh` | identical to `tags-find-taggable-resources.sh` → `aws/tagging/tags-find-taggable-resources.sh` |
| `install-software/install_software.sh` | identical to `install-software/test.sh` → `system/install-software/test.sh` |
| `resources-list-all/resourcestypes_get.sh` | identical to `list-all-resources/resourcestypes_get.sh` → `aws/resources-inventory/list-all-resources/resourcestypes_get.sh` |
| `resources-list-all/resourcetypes_get.py` | identical to `list-all-resources/resourcetypes_get.py` → `aws/resources-inventory/list-all-resources/resourcetypes_get.py` |
| `resources-list-all/securitygroups-check-for-port22.sh` | identical to `list-all-resources/securitygroups-check-for-port22.sh` → `aws/ec2/security-groups/securitygroups-check-for-port22.sh` |
| `logic_in_progress/tags_test.sh` | identical to `tags_test.sh` → `aws/tagging/tags_test.sh` |
| `network-testing/network-testing-lsof-man-partII.hcl` | identical to `network-testing/network-testing-lsof-man.hcl` → `aws/projects/ubuntu-hup/network-testing/network-testing-lsof-man.hcl` |
| `scripts-securityhub/findings.sh` | identical to `securityhub/findings.sh` → `aws/security/securityhub/findings.sh` |
| `snyk/code-vulnerabilities-report.sh` | identical to `security/code-vulnerabilities-report.sh` → `security/snyk/code-vulnerabilities-report.sh` |
| `snyk/iac-compliance-report.sh` | identical to `security/iac-compliance-report.sh` → `security/snyk/iac-compliance-report.sh` |
| `snyk/oss-vulnerabilities-report.sh` | identical to `security/oss-vulnerabilities-report.sh` → `security/snyk/oss-vulnerabilities-report.sh` |
| `snyk/snyk-org.sh` | identical to `security/snyk-org.sh` → `security/snyk/snyk-org.sh` |
| `snyk/snyk-test.sh` | identical to `security/snyk-test.sh` → `security/snyk/snyk-test.sh` |
| `sqs/002-aws-sqs-list-all-queues copy.sh` | identical to `sqs/002-aws-sqs-list-all-queues.sh` → `aws/sqs/aws-sqs-list-all-queues.sh` |
| `ubuntu_setup/hup-create-ami.sh` | identical to `ubuntu/build-ami-manual/hup-create-ami.sh` → `aws/projects/ubuntu-hup/build-ami-manual/hup-create-ami.sh` |
| `ubuntu_setup/hup-create-ssm-parameter.sh` | identical to `ubuntu/build-ami-manual/hup-create-ssm-parameter.sh` → `aws/projects/ubuntu-hup/build-ami-manual/hup-create-ssm-parameter.sh` |
| `ubuntu_setup/hup-delete-ami.sh` | identical to `ubuntu/build-ami-manual/hup-delete-ami.sh` → `aws/projects/ubuntu-hup/build-ami-manual/hup-delete-ami.sh` |
| `ubuntu_setup/hup-test-custom-ami.sh` | identical to `ubuntu/build-ami-manual/hup-test-custom-ami.sh` → `aws/projects/ubuntu-hup/build-ami-manual/hup-test-custom-ami.sh` |
| `ubuntu_setup/manual-build-the-ami.md` | identical to `ubuntu/build-ami-manual/manual-build-the-ami.md` → `aws/projects/ubuntu-hup/build-ami-manual/manual-build-the-ami.md` |
| `ubuntu_setup/ssh-create-keypair.sh` | identical to `ubuntu/build-ami-manual/ssh-create-keypair.sh` → `aws/projects/ubuntu-hup/build-ami-manual/ssh-create-keypair.sh` |
| `ubuntu_setup/build.sh` | identical to `ubuntu/build.sh` → `aws/projects/ubuntu-hup/build.sh` |
| `ubuntu_setup/hup-describe-instances.sh` | identical to `ubuntu/describe-instances.sh` → `aws/projects/ubuntu-hup/describe-instances.sh` |
| `ubuntu_setup/set-tags.yaml` | identical to `ubuntu/ec2-tests/set-tags.yaml` → `aws/projects/ubuntu-hup/ec2-tests/set-tags.yaml` |
| `ubuntu_setup/setup-ubuntu-node-manual.sh` | identical to `ubuntu/ec2-tests/setup-ubuntu-node-manual.sh` → `aws/projects/ubuntu-hup/ec2-tests/setup-ubuntu-node-manual.sh` |
| `ubuntu_setup/setup-ubuntu-node.yaml` | identical to `ubuntu/ec2-tests/setup-ubuntu-node.yaml` → `aws/projects/ubuntu-hup/ec2-tests/setup-ubuntu-node.yaml` |
| `ubuntu_setup/test-connections.yaml` | identical to `ubuntu/ec2-tests/test-connections.yaml` → `aws/projects/ubuntu-hup/ec2-tests/test-connections.yaml` |
| `ubuntu_setup/test-ubuntu-node.sh` | identical to `ubuntu/ec2-tests/test-ubuntu-node.sh` → `aws/projects/ubuntu-hup/ec2-tests/test-ubuntu-node.sh` |
| `ubuntu_setup/test-ubuntu-node.yaml` | identical to `ubuntu/ec2-tests/test-ubuntu-node.yaml` → `aws/projects/ubuntu-hup/ec2-tests/test-ubuntu-node.yaml` |
| `ubuntu_setup/get-all-instances.sh` | identical to `ubuntu/get-all-instances.sh` → `aws/projects/ubuntu-hup/get-all-instances.sh` |
| `ubuntu_setup/hup-start-stop-reboot-instances.sh` | identical to `ubuntu/start-stop-reboot-instances.sh` → `aws/projects/ubuntu-hup/start-stop-reboot-instances.sh` |
| `ubuntu_setup/test_lambda.sh` | identical to `ubuntu/test_lambda.sh` → `aws/projects/ubuntu-hup/test_lambda.sh` |
| `ubuntu_setup/hup-acc-troubleshoot.sh` | identical to `ubuntu/troubleshoot.sh` → `aws/projects/ubuntu-hup/troubleshoot.sh` |
| `_account-scripts/iam-list-accounts-alias.sh` | contained in `accounts/iam-list-accounts-alias.sh` → `aws/accounts-iam/iam-list-accounts-alias.sh` |
| `cdk_bootstrap_scripts/bootstrap-template-get.sh` | contained in `_cdk-bootstrap-scripts/bootstrap-template-get.sh` → `aws/cdk/bootstrap/bootstrap-template-get.sh` |
| `cloudformation/stacks-detect-drift.sh` | contained in `_drift-detection/stacks-detect-drift.sh` → `aws/cloudformation/drift-detection/stacks-detect-drift.sh` |
| `loggroups/loggroups-describe-count.sh` | contained in `_loggroups/loggroups-describe-count.sh` → `aws/cloudwatch/logs/loggroups-describe-count.sh` |
| `loggroups/loggroups-describe-no-retention.sh` | contained in `_loggroups/loggroups-describe-no-retention.sh` → `aws/cloudwatch/logs/loggroups-describe-no-retention.sh` |
| `purge_scripts/buckets-delete-objects.sh` | contained in `_purge-scripts/buckets-delete-objects.sh` → `aws/purge/buckets-delete-objects.sh` |
| `purge_scripts/buckets-delete.sh` | contained in `_purge-scripts/buckets-delete.sh` → `aws/purge/buckets-delete.sh` |
| `purge_scripts/iam-list-roles.sh` | contained in `_purge-scripts/iam-list-roles.sh` → `aws/purge/iam-list-roles.sh` |
| `purge_scripts/iam-policies-delete.sh` | contained in `_purge-scripts/iam-policies-delete.sh` → `aws/purge/iam-policies-delete.sh` |
| `purge_scripts/policies-and-roles-delete.sh` | contained in `_purge-scripts/policies-and-roles-delete.sh` → `aws/purge/policies-and-roles-delete.sh` |
| `purge_scripts/route53-hosted-zone-delete.sh` | contained in `_purge-scripts/route53-hosted-zone-delete.sh` → `aws/purge/route53-hosted-zone-delete.sh` |
| `purge_scripts/secretsmanager-delete-secret.sh` | contained in `_purge-scripts/secretsmanager-delete-secret.sh` → `aws/purge/secretsmanager-delete-secret.sh` |
| `purge_scripts/securitygroups-list.sh` | contained in `_purge-scripts/securitygroups-list.sh` → `aws/purge/securitygroups-list.sh` |
| `purge_scripts/securitygroups-purge.sh` | contained in `_purge-scripts/securitygroups-purge.sh` → `aws/purge/securitygroups-purge.sh` |
| `purge_scripts/tags-delete.sh` | contained in `_purge-scripts/tags-delete.sh` → `aws/purge/tags-delete.sh` |
| `purge_scripts/transfer-family-delete.sh` | contained in `_purge-scripts/transfer-family-delete.sh` → `aws/purge/transfer-family-delete.sh` |
| `python_scripts/_resources-list-all/resourcestypes_get.sh` | contained in `_resources-list-all/resourcestypes_get.sh` → `aws/resources-inventory/list-all-resources/resourcestypes_get-v2.sh` |
| `security/securitygroups-check-for-port22.sh` | contained in `list-all-resources/securitygroups-check-for-port22.sh` → `aws/ec2/security-groups/securitygroups-check-for-port22.sh` |
| `security/lambda-exposed-credentials.sh` | contained in `lambda-exposed-credentials.sh` → `aws/security/exposed-secrets/lambda-exposed-credentials.sh` |
| `_security-scripts/repositories-exposed-credentials.txt` | contained in `security/repositories-exposed-credentials.txt` → `aws/security/exposed-secrets/repositories-exposed-credentials.txt` |
| `iam-scripts/aws-get-user-info.sh` | contained in `accounts/aws-get-user-info.sh` → `aws/accounts-iam/aws-get-user-info.sh` |
| `help/_helper-scripts/chrome-list-users.sh` | contained in `chrome-list-users.sh` → `system/mac/chrome/chrome-list-users.sh` |
| `loggroups/aws-set-retention.sh` | contained in `cloudwatch/aws-set-retention.sh` → `aws/cloudwatch/logs/aws-set-retention.sh` |
| `costs-get-costs.sh` | contained in `help/_helper-scripts/costs-get-costs.sh` → `aws/cost-explorer/costs-get-costs.sh` |
| `vpc/route-tables.json` | contained in `ec2/route-tables.json` → `aws/vpc/route-tables.json` |
| `iam-all-users.sh` | contained in `help/_helper-scripts/iam-all-users.sh` → `aws/accounts-iam/iam-all-users.sh` |
| `iam-list-policies.sh` | contained in `help/_helper-scripts/iam-list-policies.sh` → `aws/accounts-iam/iam-list-policies.sh` |
| `lambda-list-deprecated-runtimes.sh` | contained in `lambda/lambda-list-deprecated-runtimes.sh` → `aws/lambda/lambda-list-deprecated-runtimes.sh` |
| `queues-list-all.sh` | contained in `help/_helper-scripts/queues-list-all.sh` → `aws/sqs/queues-list-all.sh` |
| `regions-describe.sh` | contained in `help/_helper-scripts/regions-describe.sh` → `aws/regions/regions-describe.sh` |
| `regions-get-regions-info.sh` | contained in `help/_helper-scripts/regions-get-regions-info.sh` → `aws/regions/regions-get-regions-info.sh` |
| `resources-count-all.sh` | contained in `help/_helper-scripts/resources-count-all.sh` → `aws/resources-inventory/resources-count-all.sh` |
| `resources-get-all.sh` | contained in `help/_helper-scripts/resources-get-all.sh` → `aws/resources-inventory/resources-get-all.sh` |
| `topics-list.sh` | contained in `help/_helper-scripts/topics-list.sh` → `aws/sns/topics-list.sh` |
| `rds/aws-rds.sh` | contained in `rds/096-aws-rds.sh` → `aws/rds/aws-rds.sh` |

## Variants removed (the version kept under the original name was the more complete one)

- aws/s3/buckets-list-v2.sh  (from _bucket-scripts/buckets-list.sh; v1 = buckets/buckets-list.sh)
- aws/cdk/bootstrap/bootstrap-account-v2.sh  (from cdk_bootstrap_scripts/bootstrap-account.sh; v1 = _cdk-bootstrap-scripts/bootstrap-account.sh)
- aws/cdk/bootstrap/bootstrap-tag-v2.sh  (from cdk_bootstrap_scripts/bootstrap-tag.sh; v1 = _cdk-bootstrap-scripts/bootstrap-tag.sh)
- aws/cdk/bootstrap/bootstrap-version-get-v2.sh  (from cdk_bootstrap_scripts/bootstrap-version-get.sh; v1 = _cdk-bootstrap-scripts/bootstrap-version-get.sh)
- aws/cloudformation/drift-detection/stacks-count-drifted-v2.sh  (from cloudformation/stacks-count-drifted.sh; v1 = _drift-detection/stacks-count-drifted.sh)
- aws/cloudformation/drift-detection/stacks-count-v2.sh  (from cloudformation/stacks-count.sh; v1 = _drift-detection/stacks-count.sh)
- aws/cloudformation/drift-detection/stacks-start-drift-detection-v2.sh  (from cloudformation/stacks-start-drift-detection.sh; v1 = _drift-detection/stacks-start-drift-detection.sh)
- aws/cloudformation/drift-detection/stacks-status-deleted-v2.sh  (from cloudformation/stacks-status-deleted.sh; v1 = _drift-detection/stacks-status-deleted.sh)
- aws/security/crowdstrike/crowdstrike-instancename-v2.sh  (from crowdstrike-instancename.sh; v1 = _general/crowdstrike-instancename.sh)
- aws/tagging/not-tagged-v2.sh  (from tagging/not-tagged.sh; v1 = _general/not-tagged.sh)
- aws/tagging/tags-v2.sh  (from tagging/tags.sh; v1 = _general/tags.sh)
- aws/cloudwatch/logs/loggroups-check-retention-v2.sh  (from _loggroups/loggroups-check-retention.sh; v1 = loggroups/loggroups-check-retention.sh)
- aws/cloudwatch/logs/loggroups-describe-bytes-v2.sh  (from loggroups/loggroups-describe-bytes.sh; v1 = _loggroups/loggroups-describe-bytes.sh)
- aws/purge/ami-snapshots-volumes-delete-v2.sh  (from purge_scripts/ami-snapshots-volumes-delete.sh; v1 = _purge-scripts/ami-snapshots-volumes-delete.sh)
- aws/purge/instances-terminate-all-v2.sh  (from purge_scripts/instances-terminate-all.sh; v1 = _purge-scripts/instances-terminate-all.sh)
- aws/purge/stacks-delete-v2.sh  (from purge_scripts/stacks-delete.sh; v1 = _purge-scripts/stacks-delete.sh)
- aws/cloudwatch/logs/loggroups-put-retentionperiod-v2.sh  (from _remediation-scripts/loggroups-put-retentionperiod.sh; v1 = loggroups-put-retentionperiod.sh)
- aws/cloudwatch/logs/loggroups-put-retentionperiod-v3.sh  (from loggroups/loggroups-put-retentionperiod.sh; v1 = loggroups-put-retentionperiod.sh)
- aws/tagging/tag-resources-v2.sh  (from tagging/tag-resources.sh; v1 = _remediation-scripts/tag-resources.sh)
- aws/resources-inventory/list-all-resources/resourcestypes_get-v2.sh  (from _resources-list-all/resourcestypes_get.sh; v1 = list-all-resources/resourcestypes_get.sh)
- aws/resources-inventory/list-all-resources/resourcetypes_get-v2.py  (from _resources-list-all/resourcetypes_get.py; v1 = list-all-resources/resourcetypes_get.py)
- aws/resources-inventory/list-all-resources/resourcetypes_get-v3.py  (from python_scripts/_resources-list-all/resourcetypes_get.py; v1 = list-all-resources/resourcetypes_get.py)
- aws/ec2/security-groups/securitygroups-check-for-port22-v2.sh  (from _resources-list-all/securitygroups-check-for-port22.sh; v1 = list-all-resources/securitygroups-check-for-port22.sh)
- aws/security/exposed-secrets/scan-repository-v2.sh  (from scan-repository.sh; v1 = security/scan-repository.sh)
- aws/apigateway/api-gateway-v2.sh  (from scripts-apigateway/api-gateway.sh; v1 = apigateway/api-gateway.sh)
- aws/cloudwatch/logs/aws-count-logs-v2.sh  (from aws-count-logs.sh; v1 = loggroups/aws-count-logs.sh)
- aws/cost-explorer/report-tables/backup-drift-v2.sh  (from logic_in_progress/backup-drift.sh; v1 = backup-drift.sh)
- aws/s3/s3-file-copy-v2.sh  (from cdk_bootstrap_scripts/s3-file-copy.sh; v1 = buckets/s3-file-copy.sh)
- aws/s3/s3-get-bucketsize-v2.sh  (from cdk_bootstrap_scripts/s3-get-bucketsize.sh; v1 = buckets/s3-get-bucketsize.sh)
- aws/cloudformation/update_stack-v2.sh  (from cdk_bootstrap_scripts/update_stack.sh; v1 = cloudformation/update_stack.sh)
- system/mac/chrome/chrome-profiles-v2.sh  (from chrome-profiles.sh; v1 = help/_helper-scripts/chrome-profiles.sh)
- aws/cost-explorer/report-tables/clear-drift-v2.sh  (from logic_in_progress/clear-drift.sh; v1 = clear-drift.sh)
- aws/cloudformation/cloudformation-list-exports-v2.sh  (from help/_helper-scripts/cloudformation-list-exports.sh; v1 = cloudformation-list-exports.sh)
- aws/cloudwatch/logs/cloudwatch-loggroups-v2.sh  (from loggroups/cloudwatch-loggroups.sh; v1 = cloudformation/cloudwatch-loggroups.sh)
- aws/cloudwatch/logs/cloudwatch-loggroups-v3.sh  (from cloudwatch/cloudwatch-loggroups.sh; v1 = cloudformation/cloudwatch-loggroups.sh)
- aws/cloudwatch/logs/cloudwatch-logs-checker-v2.sh  (from cloudwatch/cloudwatch-logs-checker.sh; v1 = loggroups/cloudwatch-logs-checker.sh)
- aws/cloudwatch/logs/loggroups-set-retention-1-v2.sh  (from loggroups/loggroups-set-retention-1.sh; v1 = cloudwatch/loggroups-set-retention-1.sh)
- aws/cognito/cloudtrail/LookupEvents-v2.txt  (from input/LookupEvents.txt; v1 = cognito/LookupEvents.txt)
- aws/config/get-discovered-resource-counts-v2.sh  (from securityhub/get-discovered-resource-counts.sh; v1 = configservice-resources/get-discovered-resource-counts.sh)
- aws/cost-explorer/aws-costs-v2.sh  (from costs-scripts/aws-costs.sh; v1 = costs-scripts/aws-costs copy.sh)
- aws/resources-inventory/count_all_resources-v2.sh  (from help/_helper-scripts/count_all_resources.sh; v1 = count_all_resources.sh)
- aws/vpc/network-interfaces/aws-describe-network-interfaces-v2.sh  (from securitygroups/004-aws-describe-network-interfaces.sh; v1 = securitygroups/aws-describe-network-interfaces.sh)
- aws/vpc/network-interfaces/aws-describe-network-interfaces-v3.sh  (from securitygroups/004-aws-describe-network-interfaces copy.sh; v1 = securitygroups/aws-describe-network-interfaces.sh)
- dev-tools/docker/docker-clean-v2.sh  (from docker-clean.sh; v1 = docker/docker-clean.sh)
- aws/ec2/instances/ec2-describe-instances-v2.sh  (from ec2-describe-instances.sh; v1 = help/_helper-scripts/ec2-describe-instances.sh)
- aws/ec2/instances/ec2-get-all-instances-v2.sh  (from ec2-get-all-instances.sh; v1 = help/_helper-scripts/ec2-get-all-instances.sh)
- aws/ec2/instances/ec2-get-instance-os-info-v2.sh  (from ec2-get-instance-os-info.sh; v1 = help/_helper-scripts/ec2-get-instance-os-info.sh)
- aws/security/exposed-secrets/exposing-secrets-v2.sh  (from help/_helper-scripts/exposing-secrets.sh; v1 = exposing-secrets.sh)
- aws/ecs-fargate/remove-task-definition-v2.sh  (from scripts-to-remove-taskdefinition-in-aws/remove-task-definition.sh; v1 = fargate/remove-task-definition copy.sh)
- aws/ecs-fargate/remove-task-definition-v3.sh  (from fargate/remove-task-definition.sh; v1 = fargate/remove-task-definition copy.sh)
- python/aws/lambda-gui/lambda-gui-v2.py  (from python_scripts/gui/lambda-source/lambda-gui.py; v1 = gui/lambda-source/lambda-gui.py)
- python/aws/lambda-gui/lambda-v2.sh  (from python_scripts/gui/lambda-source/lambda.sh; v1 = gui/lambda-source/lambda.sh)
- aws/lambda/lambda-describe-logs-v2.sh  (from lambda-describe-logs.sh; v1 = help/_helper-scripts/lambda-describe-logs.sh)
- aws/elb/loadbalancer-describe-logs-v2.sh  (from loadbalancer-describe-logs.sh; v1 = help/_helper-scripts/loadbalancer-describe-logs.sh)
- aws/cloudformation/stacks-list-v2.sh  (from stacks-list.sh; v1 = help/_helper-scripts/stacks-list.sh)
- dev-tools/jq/jq-v2.md  (from help/jq.md; v1 = readme_collection/jq.md)
- aws/lambda/aws-lambda-list-runtimes-1-v2.sh  (from lambda/008-aws-lambda-list-runtimes-1 copy.sh; v1 = lambda/aws-lambda-list-runtimes-1.sh)
- aws/lambda/aws-lambda-list-runtimes-v2.sh  (from lambda/009-aws-lambda-list-runtimes.sh; v1 = lambda/aws-lambda-list-runtimes.sh)
- aws/lambda/aws-lambda-list-runtimes-v3.sh  (from lambda/009-aws-lambda-list-runtimes copy.sh; v1 = lambda/aws-lambda-list-runtimes.sh)
- aws/resources-inventory/resources-details-v2.sh  (from logic_in_progress/resources-details.sh; v1 = resources-details.sh)
- python/requirements-v2.txt  (from python_scripts/requirements.txt; v1 = python/requirements.txt)
- aws/security/securityhub/count-all-findings-v2.sh  (from scripts-securityhub/count-all-findings.sh; v1 = securityhub/count-all-findings.sh)
- aws/security/securityhub/count-resources-v2.sh  (from scripts-securityhub/count-resources.sh; v1 = securityhub/count-resources.sh)
- aws/ec2/security-groups/aws-unused-securitygroups-v2.sh  (from securitygroups/003-aws-unused-securitygroups copy.sh; v1 = securitygroups/003-aws-unused-securitygroups.sh)
- aws/ec2/security-groups/aws-unused-securitygroups-v3.sh  (from securitygroups/aws-unused-securitygroups.sh; v1 = securitygroups/003-aws-unused-securitygroups.sh)
- aws/sqs/aws-sqs-list-all-queues-v2.sh  (from sqs/aws-sqs-list-all-queues.sh; v1 = sqs/002-aws-sqs-list-all-queues.sh)
- aws/projects/ubuntu-hup/ssm-connect-v2.sh  (from ubuntu/ssm-connect.sh; v1 = ubuntu_setup/ssm-connect.sh)

## Moved

| Old path | New path |
|---|---|
| `DMS/example-dms-stack.ts` | `aws/cdk/projects/dms-oracle/example-dms-stack.ts` |
| `DMS/test-oracle-se2-db-stack.ts` | `aws/cdk/projects/dms-oracle/test-oracle-se2-db-stack.ts` |
| `DMS/test-oracle-se2-dms-stack.ts` | `aws/cdk/projects/dms-oracle/test-oracle-se2-dms-stack.ts` |
| `README.md` | `security/snyk/README-snyk-cli-env.md` |
| `README_CONVERT_CLICKOPS.md` | `aws/cognito/README_CONVERT_CLICKOPS.md` |
| `_account-scripts/aws-accounts.txt` | `aws/accounts-iam/aws-accounts.txt` |
| `accounts/iam-list-accounts-alias.sh` | `aws/accounts-iam/iam-list-accounts-alias.sh` |
| `accounts/sts-get-caller-identity.sh` | `aws/accounts-iam/sts-get-caller-identity.sh` |
| `buckets/buckets-count.sh` | `aws/s3/buckets-count.sh` |
| `buckets/buckets-get-size.sh` | `aws/s3/buckets-get-size.sh` |
| `buckets/buckets-list.sh` | `aws/s3/buckets-list.sh` |
| `_bucket-scripts/buckets-list.sh` | `aws/s3/buckets-list-v2.sh` |
| `_cdk-bootstrap-scripts/bootstrap-account.sh` | `aws/cdk/bootstrap/bootstrap-account.sh` |
| `cdk_bootstrap_scripts/bootstrap-account.sh` | `aws/cdk/bootstrap/bootstrap-account-v2.sh` |
| `_cdk-bootstrap-scripts/bootstrap-tag.sh` | `aws/cdk/bootstrap/bootstrap-tag.sh` |
| `cdk_bootstrap_scripts/bootstrap-tag.sh` | `aws/cdk/bootstrap/bootstrap-tag-v2.sh` |
| `_cdk-bootstrap-scripts/bootstrap-template-get.sh` | `aws/cdk/bootstrap/bootstrap-template-get.sh` |
| `_cdk-bootstrap-scripts/bootstrap-version-get.sh` | `aws/cdk/bootstrap/bootstrap-version-get.sh` |
| `cdk_bootstrap_scripts/bootstrap-version-get.sh` | `aws/cdk/bootstrap/bootstrap-version-get-v2.sh` |
| `_drift-detection/stacks-count-drifted.sh` | `aws/cloudformation/drift-detection/stacks-count-drifted.sh` |
| `cloudformation/stacks-count-drifted.sh` | `aws/cloudformation/drift-detection/stacks-count-drifted-v2.sh` |
| `_drift-detection/stacks-count.sh` | `aws/cloudformation/drift-detection/stacks-count.sh` |
| `cloudformation/stacks-count.sh` | `aws/cloudformation/drift-detection/stacks-count-v2.sh` |
| `_drift-detection/stacks-detect-drift.sh` | `aws/cloudformation/drift-detection/stacks-detect-drift.sh` |
| `_drift-detection/stacks-start-drift-detection.sh` | `aws/cloudformation/drift-detection/stacks-start-drift-detection.sh` |
| `cloudformation/stacks-start-drift-detection.sh` | `aws/cloudformation/drift-detection/stacks-start-drift-detection-v2.sh` |
| `_drift-detection/stacks-status-deleted.sh` | `aws/cloudformation/drift-detection/stacks-status-deleted.sh` |
| `cloudformation/stacks-status-deleted.sh` | `aws/cloudformation/drift-detection/stacks-status-deleted-v2.sh` |
| `find_and_chmod.sh` | `dev-tools/shell/find_and_chmod.sh` |
| `_general/crowdstrike-instancename.sh` | `aws/security/crowdstrike/crowdstrike-instancename.sh` |
| `crowdstrike-instancename.sh` | `aws/security/crowdstrike/crowdstrike-instancename-v2.sh` |
| `_general/not-tagged.sh` | `aws/tagging/not-tagged.sh` |
| `tagging/not-tagged.sh` | `aws/tagging/not-tagged-v2.sh` |
| `_general/tags-resources-not-tagged.sh` | `aws/tagging/tags-resources-not-tagged.sh` |
| `_general/tags.sh` | `aws/tagging/tags.sh` |
| `tagging/tags.sh` | `aws/tagging/tags-v2.sh` |
| `loggroups/loggroups-check-retention.sh` | `aws/cloudwatch/logs/loggroups-check-retention.sh` |
| `_loggroups/loggroups-check-retention.sh` | `aws/cloudwatch/logs/loggroups-check-retention-v2.sh` |
| `_loggroups/loggroups-describe-bytes.sh` | `aws/cloudwatch/logs/loggroups-describe-bytes.sh` |
| `loggroups/loggroups-describe-bytes.sh` | `aws/cloudwatch/logs/loggroups-describe-bytes-v2.sh` |
| `_loggroups/loggroups-describe-count.sh` | `aws/cloudwatch/logs/loggroups-describe-count.sh` |
| `_loggroups/loggroups-describe-no-retention.sh` | `aws/cloudwatch/logs/loggroups-describe-no-retention.sh` |
| `_purge-scripts/ami-snapshots-volumes-delete.sh` | `aws/purge/ami-snapshots-volumes-delete.sh` |
| `purge_scripts/ami-snapshots-volumes-delete.sh` | `aws/purge/ami-snapshots-volumes-delete-v2.sh` |
| `_purge-scripts/buckets-delete-objects.sh` | `aws/purge/buckets-delete-objects.sh` |
| `_purge-scripts/buckets-delete.sh` | `aws/purge/buckets-delete.sh` |
| `_purge-scripts/iam-list-roles.sh` | `aws/purge/iam-list-roles.sh` |
| `_purge-scripts/iam-policies-delete.sh` | `aws/purge/iam-policies-delete.sh` |
| `_purge-scripts/instances-terminate-all.sh` | `aws/purge/instances-terminate-all.sh` |
| `purge_scripts/instances-terminate-all.sh` | `aws/purge/instances-terminate-all-v2.sh` |
| `_purge-scripts/policies-and-roles-delete.sh` | `aws/purge/policies-and-roles-delete.sh` |
| `_purge-scripts/route53-hosted-zone-delete.sh` | `aws/purge/route53-hosted-zone-delete.sh` |
| `_purge-scripts/secretsmanager-delete-secret.sh` | `aws/purge/secretsmanager-delete-secret.sh` |
| `_purge-scripts/securitygroups-list.sh` | `aws/purge/securitygroups-list.sh` |
| `_purge-scripts/securitygroups-purge.sh` | `aws/purge/securitygroups-purge.sh` |
| `_purge-scripts/stacks-delete.sh` | `aws/purge/stacks-delete.sh` |
| `purge_scripts/stacks-delete.sh` | `aws/purge/stacks-delete-v2.sh` |
| `_purge-scripts/tags-delete.sh` | `aws/purge/tags-delete.sh` |
| `_purge-scripts/transfer-family-delete.sh` | `aws/purge/transfer-family-delete.sh` |
| `loggroups-put-retentionperiod.sh` | `aws/cloudwatch/logs/loggroups-put-retentionperiod.sh` |
| `_remediation-scripts/loggroups-put-retentionperiod.sh` | `aws/cloudwatch/logs/loggroups-put-retentionperiod-v2.sh` |
| `loggroups/loggroups-put-retentionperiod.sh` | `aws/cloudwatch/logs/loggroups-put-retentionperiod-v3.sh` |
| `_remediation-scripts/tag-resources.sh` | `aws/tagging/tag-resources.sh` |
| `tagging/tag-resources.sh` | `aws/tagging/tag-resources-v2.sh` |
| `_resources-list-all/resources_980553715119_20221121023520.json` | `aws/resources-inventory/list-all-resources/resources_980553715119_20221121023520.json` |
| `list-all-resources/resourcestypes_get.sh` | `aws/resources-inventory/list-all-resources/resourcestypes_get.sh` |
| `_resources-list-all/resourcestypes_get.sh` | `aws/resources-inventory/list-all-resources/resourcestypes_get-v2.sh` |
| `list-all-resources/resourcetypes_get.py` | `aws/resources-inventory/list-all-resources/resourcetypes_get.py` |
| `_resources-list-all/resourcetypes_get.py` | `aws/resources-inventory/list-all-resources/resourcetypes_get-v2.py` |
| `python_scripts/_resources-list-all/resourcetypes_get.py` | `aws/resources-inventory/list-all-resources/resourcetypes_get-v3.py` |
| `list-all-resources/securitygroups-check-for-port22.sh` | `aws/ec2/security-groups/securitygroups-check-for-port22.sh` |
| `_resources-list-all/securitygroups-check-for-port22.sh` | `aws/ec2/security-groups/securitygroups-check-for-port22-v2.sh` |
| `lambda-exposed-credentials.sh` | `aws/security/exposed-secrets/lambda-exposed-credentials.sh` |
| `security/repositories-exposed-credentials.txt` | `aws/security/exposed-secrets/repositories-exposed-credentials.txt` |
| `security/scan-repository.sh` | `aws/security/exposed-secrets/scan-repository.sh` |
| `scan-repository.sh` | `aws/security/exposed-secrets/scan-repository-v2.sh` |
| `_teams/_central/01-ec2-central.sh` | `aws/security/crowdstrike/teams/central/01-ec2-central.sh` |
| `_teams/_cest/01-ec2-cest.sh` | `aws/security/crowdstrike/teams/cest/01-ec2-cest.sh` |
| `_teams/_css/01-ec2-css-build.sh` | `aws/security/crowdstrike/teams/css/01-ec2-css-build.sh` |
| `_teams/_css/02-ec2-css-nonprod.sh` | `aws/security/crowdstrike/teams/css/02-ec2-css-nonprod.sh` |
| `_teams/_css/03-ec2-css-prod.sh` | `aws/security/crowdstrike/teams/css/03-ec2-css-prod.sh` |
| `_teams/_datasquad/01-ec2-datasquad-build.sh` | `aws/security/crowdstrike/teams/datasquad/01-ec2-datasquad-build.sh` |
| `_teams/_datasquad/02-ec2-datasquad-nonprod.sh` | `aws/security/crowdstrike/teams/datasquad/02-ec2-datasquad-nonprod.sh` |
| `_teams/_datasquad/03-ec2-datasquad-prod.sh` | `aws/security/crowdstrike/teams/datasquad/03-ec2-datasquad-prod.sh` |
| `_teams/_ds/01-ec2-pcs-build.sh` | `aws/security/crowdstrike/teams/ds/01-ec2-pcs-build.sh` |
| `_teams/_ds/02-ec2-pcs-nonprod.sh` | `aws/security/crowdstrike/teams/ds/02-ec2-pcs-nonprod.sh` |
| `_teams/_ds/03-ec2-pcs-prod.sh` | `aws/security/crowdstrike/teams/ds/03-ec2-pcs-prod.sh` |
| `_teams/_lvk-prod/01-ec2-lvk-prod.sh` | `aws/security/crowdstrike/teams/lvk-prod/01-ec2-lvk-prod.sh` |
| `_teams/_omnichannel/01-ec2-omnichannel.sh` | `aws/security/crowdstrike/teams/omnichannel/01-ec2-omnichannel.sh` |
| `_teams/_oplage/01-ec2-oplage.sh` | `aws/security/crowdstrike/teams/oplage/01-ec2-oplage.sh` |
| `_teams/_oplage/02-crowdstrike-extra.sh` | `aws/security/crowdstrike/teams/oplage/02-crowdstrike-extra.sh` |
| `_teams/_s3/01-ec2-subscriptions-build.sh` | `aws/security/crowdstrike/teams/s3/01-ec2-subscriptions-build.sh` |
| `_teams/_s3/01-ec2-subscriptions-nonprod.sh` | `aws/security/crowdstrike/teams/s3/01-ec2-subscriptions-nonprod.sh` |
| `_teams/_s3/01-ec2-subscriptions-prod.sh` | `aws/security/crowdstrike/teams/s3/01-ec2-subscriptions-prod.sh` |
| `_teams/_sru/01-ec2-sru-build.sh` | `aws/security/crowdstrike/teams/sru/01-ec2-sru-build.sh` |
| `_teams/_sru/02-ec2-sru-nonprod.sh` | `aws/security/crowdstrike/teams/sru/02-ec2-sru-nonprod.sh` |
| `_teams/_sru/03-ec2-sru-prod.sh` | `aws/security/crowdstrike/teams/sru/03-ec2-sru-prod.sh` |
| `_teams/_telephony/01-ec2-telephony.sh` | `aws/security/crowdstrike/teams/telephony/01-ec2-telephony.sh` |
| `accounts/aliasfinder.sh` | `aws/accounts-iam/aliasfinder.sh` |
| `accounts/aws-get-user-info.sh` | `aws/accounts-iam/aws-get-user-info.sh` |
| `accounts/aws-sts-get-caller-identity.sh` | `aws/accounts-iam/aws-sts-get-caller-identity.sh` |
| `accounts/aws-when-was-user-created.sh` | `aws/accounts-iam/aws-when-was-user-created.sh` |
| `android/workout/MainActivity.kt` | `apps/android-workout/MainActivity.kt` |
| `android/workout/data/WorkoutModels.kt` | `apps/android-workout/data/WorkoutModels.kt` |
| `android/workout/data/WorkoutViewModel.kt` | `apps/android-workout/data/WorkoutViewModel.kt` |
| `android/workout/ui/screens/HomeScreen.kt` | `apps/android-workout/ui/screens/HomeScreen.kt` |
| `android/workout/ui/screens/PersonalInfoScreen.kt` | `apps/android-workout/ui/screens/PersonalInfoScreen.kt` |
| `android/workout/ui/screens/SettingsMenu.kt` | `apps/android-workout/ui/screens/SettingsMenu.kt` |
| `android/workout/ui/screens/SummaryScreen.kt` | `apps/android-workout/ui/screens/SummaryScreen.kt` |
| `android/workout/ui/theme/Color.kt` | `apps/android-workout/ui/theme/Color.kt` |
| `android/workout/ui/theme/Theme.kt` | `apps/android-workout/ui/theme/Theme.kt` |
| `android/workout/ui/theme/Type.kt` | `apps/android-workout/ui/theme/Type.kt` |
| `apigateway/api-gateway-set-logs.txt` | `aws/apigateway/api-gateway-set-logs.txt` |
| `apigateway/api-gateway.sh` | `aws/apigateway/api-gateway.sh` |
| `scripts-apigateway/api-gateway.sh` | `aws/apigateway/api-gateway-v2.sh` |
| `apigateway/api-gateway2.sh` | `aws/apigateway/api-gateway2.sh` |
| `apigateway/api-keys-awk.sh` | `aws/apigateway/api-keys-awk.sh` |
| `apigateway/api-log.txt` | `aws/apigateway/api-log.txt` |
| `apigateway/aws-api-gateway.sh` | `aws/apigateway/aws-api-gateway.sh` |
| `apigateway/get-api-keys.sh` | `aws/apigateway/get-api-keys.sh` |
| `apigateway/get-domain-names.sh` | `aws/apigateway/get-domain-names.sh` |
| `apigateway/get-rest-apis.sh` | `aws/apigateway/get-rest-apis.sh` |
| `availabity_zones/availability-zones.sh` | `aws/regions/availability-zones.sh` |
| `awk-remove-blank-line.sh` | `dev-tools/shell/awk/awk-remove-blank-line.sh` |
| `awk/awk_remove_spaces.sh` | `dev-tools/shell/awk/awk_remove_spaces.sh` |
| `aws-accounts-info.sh` | `aws/accounts-iam/aws-accounts-info.sh` |
| `aws-configure-list.sh` | `aws/accounts-iam/aws-configure-list.sh` |
| `loggroups/aws-count-logs.sh` | `aws/cloudwatch/logs/aws-count-logs.sh` |
| `aws-count-logs.sh` | `aws/cloudwatch/logs/aws-count-logs-v2.sh` |
| `aws-ecr.sh` | `aws/ecr/aws-ecr.sh` |
| `aws_cli/aws_cli_autocomplete.sh` | `aws/cli/aws_cli_autocomplete.sh` |
| `aws_costs/aws-monthly-costs.sh` | `aws/cost-explorer/aws-monthly-costs.sh` |
| `aws_costs/aws.jpeg` | `aws/cost-explorer/aws.jpeg` |
| `aws_costs/aws_account_costs.sh` | `aws/cost-explorer/aws_account_costs.sh` |
| `aws_costs/get_costs.sh` | `aws/cost-explorer/get_costs.sh` |
| `aws_costs/outputDetail.json` | `aws/cost-explorer/outputDetail.json` |
| `aws_costs/outputTotal.json` | `aws/cost-explorer/outputTotal.json` |
| `backup-daily.sh` | `aws/cost-explorer/report-tables/backup-daily.sh` |
| `backup-drift.sh` | `aws/cost-explorer/report-tables/backup-drift.sh` |
| `logic_in_progress/backup-drift.sh` | `aws/cost-explorer/report-tables/backup-drift-v2.sh` |
| `backup-forecast.sh` | `aws/cost-explorer/report-tables/backup-forecast.sh` |
| `backup-month.sh` | `aws/cost-explorer/report-tables/backup-month.sh` |
| `backup.sh` | `aws/cost-explorer/report-tables/backup.sh` |
| `boto-core-services-get-all.sh` | `aws/resources-inventory/boto-core-services-get-all.sh` |
| `buckets/aws-s3-copy.sh` | `aws/s3/aws-s3-copy.sh` |
| `buckets/s3-list-size.sh` | `aws/s3/s3-list-size.sh` |
| `buckets/bucket-copy-file.sh` | `aws/s3/bucket-copy-file.sh` |
| `buckets/bucket-copy-folder.sh` | `aws/s3/bucket-copy-folder.sh` |
| `buckets/bucket-size.sh` | `aws/s3/bucket-size.sh` |
| `buckets/copy-to-s3.sh` | `aws/s3/copy-to-s3.sh` |
| `buckets/list-buckets.sh` | `aws/s3/list-buckets.sh` |
| `buckets/list-objects.sh` | `aws/s3/list-objects.sh` |
| `buckets/s3-bucket-owener-policy.yml` | `aws/s3/s3-bucket-owener-policy.yml` |
| `buckets/s3-copy-sync.sh` | `aws/s3/s3-copy-sync.sh` |
| `buckets/s3-copy.sh` | `aws/s3/s3-copy.sh` |
| `buckets/s3-copy.txt` | `aws/s3/s3-copy.txt` |
| `buckets/s3-delete-bucket.sh` | `aws/s3/s3-delete-bucket.sh` |
| `buckets/s3-file-copy.sh` | `aws/s3/s3-file-copy.sh` |
| `cdk_bootstrap_scripts/s3-file-copy.sh` | `aws/s3/s3-file-copy-v2.sh` |
| `buckets/s3-get-bucketsize.sh` | `aws/s3/s3-get-bucketsize.sh` |
| `cdk_bootstrap_scripts/s3-get-bucketsize.sh` | `aws/s3/s3-get-bucketsize-v2.sh` |
| `buckets/s3-lb.sh` | `aws/s3/s3-lb.sh` |
| `buckets/s3-list-buckets.sh` | `aws/s3/s3-list-buckets.sh` |
| `buckets/s3-set-sse-AES256.sh` | `aws/s3/s3-set-sse-AES256.sh` |
| `buckets/s3-ssl-policy-json.yml` | `aws/s3/s3-ssl-policy-json.yml` |
| `cdk_bootstrap_scripts/AWS-codepipeline-awscli-boto3-commands.txt` | `aws/codepipeline/AWS-codepipeline-awscli-boto3-commands.txt` |
| `cdk_bootstrap_scripts/README_BOOTSTRAP.md` | `aws/cdk/bootstrap/README_BOOTSTRAP.md` |
| `cdk_bootstrap_scripts/aws-cdk-bootstrap.sh` | `aws/cdk/bootstrap/aws-cdk-bootstrap.sh` |
| `cdk_bootstrap_scripts/bootstrap-delete-policy-version.sh` | `aws/cdk/bootstrap/bootstrap-delete-policy-version.sh` |
| `cdk_bootstrap_scripts/bootstrap-policy.sh` | `aws/cdk/bootstrap/bootstrap-policy.sh` |
| `cdk_bootstrap_scripts/bootstrap-template.yaml` | `aws/cdk/bootstrap/bootstrap-template.yaml` |
| `cdk_bootstrap_scripts/bootstrap-update-policy.sh` | `aws/cdk/bootstrap/bootstrap-update-policy.sh` |
| `cdk_bootstrap_scripts/bootstrap.sh` | `aws/cdk/bootstrap/bootstrap.sh` |
| `cdk_bootstrap_scripts/cdk-bootstrap.txt` | `aws/cdk/bootstrap/cdk-bootstrap.txt` |
| `cdk_bootstrap_scripts/cdk-hostedzone-alias-problem.txt` | `aws/cdk/notes/cdk-hostedzone-alias-problem.txt` |
| `cdk_bootstrap_scripts/cdk-pipeline-build-bootjar-project.txt` | `aws/codepipeline/cdk-pipeline-build-bootjar-project.txt` |
| `cdk_bootstrap_scripts/cdk-resources-with-no-default-removal-policy.txt` | `aws/cdk/notes/cdk-resources-with-no-default-removal-policy.txt` |
| `cdk_bootstrap_scripts/cdk-version-test.sh` | `aws/cdk/snippets/cdk-version-test.sh` |
| `cdk_bootstrap_scripts/count-buckets.sh` | `aws/s3/count-buckets.sh` |
| `cdk_bootstrap_scripts/div-stacks.ts` | `aws/cdk/snippets/div-stacks.ts` |
| `cdk_bootstrap_scripts/generate.sh` | `aws/cdk/snippets/generate.sh` |
| `cdk_bootstrap_scripts/logggroups.txt` | `aws/cdk/notes/logggroups.txt` |
| `cdk_bootstrap_scripts/npm.txt` | `aws/cdk/notes/npm.txt` |
| `cdk_bootstrap_scripts/remove-cdk-out-script.sh` | `aws/cdk/snippets/remove-cdk-out-script.sh` |
| `cdk_bootstrap_scripts/scrips-pre-or-post-in-cdk.json` | `aws/cdk/snippets/scrips-pre-or-post-in-cdk.json` |
| `cdk_bootstrap_scripts/setting-context-values-cdk.ts` | `aws/cdk/snippets/setting-context-values-cdk.ts` |
| `cdk_bootstrap_scripts/skip-stage-pipeline.ts` | `aws/codepipeline/skip-stage-pipeline.ts` |
| `cdk_bootstrap_scripts/test.json` | `aws/cdk/snippets/test.json` |
| `cdk_bootstrap_scripts/try.sh` | `aws/cdk/snippets/try.sh` |
| `cloudformation/update_stack.sh` | `aws/cloudformation/update_stack.sh` |
| `cdk_bootstrap_scripts/update_stack.sh` | `aws/cloudformation/update_stack-v2.sh` |
| `cdk_bootstrap_scripts/userdata-secrets.txt` | `aws/cdk/notes/userdata-secrets.txt` |
| `cdk_bootstrap_scripts/validate.ts` | `aws/cdk/snippets/validate.ts` |
| `cdk_example_app/Makefile` | `aws/cdk/projects/cdk-example-app/Makefile` |
| `cdk_example_app/cdk-app-example` | `aws/cdk/projects/cdk-example-app/cdk-app-example` |
| `cdk_example_app/cdk-app-example-stack` | `aws/cdk/projects/cdk-example-app/cdk-app-example-stack` |
| `cdk_example_app/cdk_example.md` | `aws/cdk/projects/cdk-example-app/cdk_example.md` |
| `cdk_example_app/functions/app.py` | `aws/cdk/projects/cdk-example-app/functions/app.py` |
| `cdk_example_app/functions/main.go` | `aws/cdk/projects/cdk-example-app/functions/main.go` |
| `cdk_example_app/gitignore` | `aws/cdk/projects/cdk-example-app/gitignore` |
| `cdk_example_app/images/extended_diagram.png` | `aws/cdk/projects/cdk-example-app/images/extended_diagram.png` |
| `cdk_example_app/make-new-cdk-app.sh` | `aws/cdk/projects/cdk-example-app/make-new-cdk-app.sh` |
| `cdk_example_app/test/cdk-app-example.test.ts` | `aws/cdk/projects/cdk-example-app/test/cdk-app-example.test.ts` |
| `cdk_example_app/test/iac-compliance-report.sh` | `aws/cdk/projects/cdk-example-app/test/iac-compliance-report.sh` |
| `cdk_example_app/test/node-version.test.ts` | `aws/cdk/projects/cdk-example-app/test/node-version.test.ts` |
| `security/.snyk` | `security/snyk/.snyk` |
| `cdk_examples/cloudwatch-dashboard.ts` | `aws/cdk/snippets/cloudwatch-dashboard.ts` |
| `cdk_examples/example.ts` | `aws/cdk/snippets/example.ts` |
| `cdk_examples/modify-logical-id.ts` | `aws/cdk/snippets/modify-logical-id.ts` |
| `cdk_examples/tag-compliance.ts` | `aws/cdk/snippets/tag-compliance.ts` |
| `cdkgo_demo/cdkgo_demo.md` | `aws/cdk/projects/cdkgo-demo/cdkgo_demo.md` |
| `cdkgo_demo/default-cdk-go-app.sh` | `aws/cdk/projects/cdkgo-demo/default-cdk-go-app.sh` |
| `cdkgo_demo/deployment.png` | `aws/cdk/projects/cdkgo-demo/deployment.png` |
| `cdkgo_demo/gitignore` | `aws/cdk/projects/cdkgo-demo/gitignore` |
| `cdkgo_demo/latest_ubuntu.sh` | `aws/cdk/projects/cdkgo-demo/latest_ubuntu.sh` |
| `cdkgo_demo/new-cdk-go-app.sh` | `aws/cdk/projects/cdkgo-demo/new-cdk-go-app.sh` |
| `cdkgo_demo/new-cdkgo-app` | `aws/cdk/projects/cdkgo-demo/new-cdkgo-app` |
| `cdkgo_demo/new-cdkgo-app-test` | `aws/cdk/projects/cdkgo-demo/new-cdkgo-app-test` |
| `cdkgo_demo/new_cdk_app.sh` | `aws/cdk/projects/cdkgo-demo/new_cdk_app.sh` |
| `check-crowdstrike.sh` | `aws/security/crowdstrike/check-crowdstrike.sh` |
| `check-ssm.sh` | `aws/ssm/check-ssm.sh` |
| `chrome-list-users.sh` | `system/mac/chrome/chrome-list-users.sh` |
| `help/_helper-scripts/chrome-profiles.sh` | `system/mac/chrome/chrome-profiles.sh` |
| `chrome-profiles.sh` | `system/mac/chrome/chrome-profiles-v2.sh` |
| `chrome.sh` | `system/mac/chrome/chrome.sh` |
| `clean-amis.sh` | `aws/ec2/amis/clean-amis.sh` |
| `clean-node.sh` | `dev-tools/node-npm/clean-node.sh` |
| `clear-daily.sh` | `aws/cost-explorer/report-tables/clear-daily.sh` |
| `clear-drift.sh` | `aws/cost-explorer/report-tables/clear-drift.sh` |
| `logic_in_progress/clear-drift.sh` | `aws/cost-explorer/report-tables/clear-drift-v2.sh` |
| `clear-forecasted.sh` | `aws/cost-explorer/report-tables/clear-forecasted.sh` |
| `clear-month.sh` | `aws/cost-explorer/report-tables/clear-month.sh` |
| `clear-rules.sh` | `aws/cost-explorer/report-tables/clear-rules.sh` |
| `clear.sh` | `aws/cost-explorer/report-tables/clear.sh` |
| `cloudformation-list-exports.sh` | `aws/cloudformation/cloudformation-list-exports.sh` |
| `help/_helper-scripts/cloudformation-list-exports.sh` | `aws/cloudformation/cloudformation-list-exports-v2.sh` |
| `cloudformation/aws-cloudwatch-list-metrics.sh` | `aws/cloudwatch/metrics/aws-cloudwatch-list-metrics.sh` |
| `cloudformation/cloudformation-bad-stacks.sh` | `aws/cloudformation/cloudformation-bad-stacks.sh` |
| `cloudformation/cloudformation-cancel-update.sh` | `aws/cloudformation/cloudformation-cancel-update.sh` |
| `cloudformation/cloudformation-check-if-resources-are-part-of-stack.sh` | `aws/cloudformation/cloudformation-check-if-resources-are-part-of-stack.sh` |
| `cloudformation/cloudformation-check-stack-resources.sh` | `aws/cloudformation/cloudformation-check-stack-resources.sh` |
| `cloudformation/cloudformation-continue-rollback.sh` | `aws/cloudformation/cloudformation-continue-rollback.sh` |
| `cloudformation/cloudformation-drift-detection-status.txt` | `aws/cloudformation/cloudformation-drift-detection-status.txt` |
| `cloudformation/cloudformation-stacks.sh` | `aws/cloudformation/cloudformation-stacks.sh` |
| `cloudformation/cloudformation.sh` | `aws/cloudformation/cloudformation.sh` |
| `cloudformation/cloudformation.txt` | `aws/cloudformation/cloudformation.txt` |
| `cloudformation/cloudwatch-loggroups.sh` | `aws/cloudwatch/logs/cloudwatch-loggroups.sh` |
| `loggroups/cloudwatch-loggroups.sh` | `aws/cloudwatch/logs/cloudwatch-loggroups-v2.sh` |
| `cloudwatch/cloudwatch-loggroups.sh` | `aws/cloudwatch/logs/cloudwatch-loggroups-v3.sh` |
| `cloudformation/conformance-packs.sh` | `aws/config/conformance-packs.sh` |
| `cloudformation/crowdstrike-02.yml` | `aws/cloudformation/templates/crowdstrike-02.yml` |
| `cloudformation/crowdstrike.ts` | `aws/cloudformation/templates/crowdstrike.ts` |
| `cloudformation/crowdstrike.yml` | `aws/cloudformation/templates/crowdstrike.yml` |
| `cloudformation/custom-cmk-policy.yml` | `aws/cloudformation/templates/custom-cmk-policy.yml` |
| `cloudformation/describe-stack-resources.sh` | `aws/cloudformation/describe-stack-resources.sh` |
| `cloudformation/proxy.yml` | `aws/cloudformation/templates/proxy.yml` |
| `cloudformation/sns-policis.yml` | `aws/cloudformation/templates/sns-policis.yml` |
| `cloudwatch/aws-set-retention.sh` | `aws/cloudwatch/logs/aws-set-retention.sh` |
| `cloudwatch/cloudwatch-get-metric-widget-image.sh` | `aws/cloudwatch/metrics/cloudwatch-get-metric-widget-image.sh` |
| `cloudwatch/cloudwatch-list-metrics.sh` | `aws/cloudwatch/metrics/cloudwatch-list-metrics.sh` |
| `loggroups/cloudwatch-logs-checker.sh` | `aws/cloudwatch/logs/cloudwatch-logs-checker.sh` |
| `cloudwatch/cloudwatch-logs-checker.sh` | `aws/cloudwatch/logs/cloudwatch-logs-checker-v2.sh` |
| `cloudwatch/count-loggroups-without-retention.sh` | `aws/cloudwatch/logs/count-loggroups-without-retention.sh` |
| `cloudwatch/get-logs.sh` | `aws/cloudwatch/logs/get-logs.sh` |
| `cloudwatch/get-logs4.sh` | `aws/cloudwatch/logs/get-logs4.sh` |
| `cloudwatch/getlogs2.sh` | `aws/cloudwatch/logs/getlogs2.sh` |
| `cloudwatch/graph.png` | `aws/cloudwatch/metrics/graph.png` |
| `cloudwatch/log.txt` | `aws/cloudwatch/logs/log.txt` |
| `cloudwatch/loggroups-set-retention-1.sh` | `aws/cloudwatch/logs/loggroups-set-retention-1.sh` |
| `loggroups/loggroups-set-retention-1.sh` | `aws/cloudwatch/logs/loggroups-set-retention-1-v2.sh` |
| `cloudwatch/loggroups-set-retention-2.sh` | `aws/cloudwatch/logs/loggroups-set-retention-2.sh` |
| `cloudwatch/loggroups-set-retention.sh` | `aws/cloudwatch/logs/loggroups-set-retention.sh` |
| `cloudwatch/metrics.txt` | `aws/cloudwatch/metrics/metrics.txt` |
| `cloudwatch/set-retention-on-loggroup-policy.json` | `aws/cloudwatch/logs/set-retention-on-loggroup-policy.json` |
| `cloudwatch/set-retention-period.py` | `aws/cloudwatch/logs/set-retention-period.py` |
| `cloudwatch/set-retention.sh` | `aws/cloudwatch/logs/set-retention.sh` |
| `cloudwatch/template.csv` | `aws/cloudwatch/metrics/template.csv` |
| `cloudwatch/usagetype-values.txt` | `aws/cloudwatch/metrics/usagetype-values.txt` |
| `codebuild/codebuild-images.sh` | `aws/codebuild/codebuild-images.sh` |
| `cognito-sms.sh` | `aws/cognito/ses-sms/cognito-sms.sh` |
| `cognito/LookupEvents.txt` | `aws/cognito/cloudtrail/LookupEvents.txt` |
| `input/LookupEvents.txt` | `aws/cognito/cloudtrail/LookupEvents-v2.txt` |
| `cognito/bounced_emails.sh` | `aws/cognito/ses-bounces/bounced_emails.sh` |
| `cognito/change_user_attributes.sh` | `aws/cognito/users/change_user_attributes.sh` |
| `cognito/change_user_attributes_2.sh` | `aws/cognito/users/change_user_attributes_2.sh` |
| `cognito/cloudtrail_count.sh` | `aws/cognito/cloudtrail/cloudtrail_count.sh` |
| `cognito/cloudtrail_count_one.sh` | `aws/cognito/cloudtrail/cloudtrail_count_one.sh` |
| `cognito/cloudtrail_find_events.sh` | `aws/cognito/cloudtrail/cloudtrail_find_events.sh` |
| `cognito/cloudtrail_find_events_app.sh` | `aws/cognito/cloudtrail/cloudtrail_find_events_app.sh` |
| `cognito/cloudtrail_find_events_diagnostic.sh` | `aws/cognito/cloudtrail/cloudtrail_find_events_diagnostic.sh` |
| `cognito/cloudtrail_find_users.sh` | `aws/cognito/cloudtrail/cloudtrail_find_users.sh` |
| `cognito/cloudtrail_output.sh` | `aws/cognito/cloudtrail/cloudtrail_output.sh` |
| `cognito/cloudtrail_uniq.sh` | `aws/cognito/cloudtrail/cloudtrail_uniq.sh` |
| `cognito/cognito_device.js` | `aws/cognito/device/cognito_device.js` |
| `cognito/cognito_device.sh` | `aws/cognito/device/cognito_device.sh` |
| `cognito/cognito_user_auth_events.sh` | `aws/cognito/users/cognito_user_auth_events.sh` |
| `cognito/cognito_users.sh` | `aws/cognito/users/cognito_users.sh` |
| `cognito/count_users_details.sh` | `aws/cognito/users/count_users_details.sh` |
| `cognito/device/index.html` | `aws/cognito/device/index.html` |
| `cognito/device/login.js` | `aws/cognito/device/login.js` |
| `cognito/device/main.css` | `aws/cognito/device/main.css` |
| `cognito/device/package.json` | `aws/cognito/device/package.json` |
| `cognito/device/remove_device_keys.sh` | `aws/cognito/device/remove_device_keys.sh` |
| `cognito/device/vite.config.js` | `aws/cognito/device/vite.config.js` |
| `cognito/distributie_tools_report_20251112_101140.txt` | `aws/cognito/reports/distributie_tools_report_20251112_101140.txt` |
| `cognito/failed_attempts_all.sh` | `aws/cognito/users/failed_attempts_all.sh` |
| `cognito/failed_attempts_password.sh` | `aws/cognito/users/failed_attempts_password.sh` |
| `cognito/find_boucers_with_id.sh` | `aws/cognito/ses-bounces/find_boucers_with_id.sh` |
| `cognito/find_bouncers.sh` | `aws/cognito/ses-bounces/find_bouncers.sh` |
| `cognito/find_email.sh` | `aws/cognito/users/find_email.sh` |
| `cognito/find_events.sh` | `aws/cognito/users/find_events.sh` |
| `cognito/find_unique_mfa_users.sh` | `aws/cognito/mfa/find_unique_mfa_users.sh` |
| `cognito/idp_info.sh` | `aws/cognito/users/idp_info.sh` |
| `cognito/mfa-check-verified-email/check_verified_email.sh` | `aws/cognito/mfa/check-verified-email/check_verified_email.sh` |
| `cognito/mfa-extended-auth-report/cognito_auth_report.sh` | `aws/cognito/mfa/extended-auth-report/cognito_auth_report.sh` |
| `cognito/mfa-find-email/find_email.sh` | `aws/cognito/mfa/find-email/find_email.sh` |
| `cognito/mfa-find-messages-in-queue/find_messages_in_queue.sh` | `aws/cognito/mfa/find-messages-in-queue/find_messages_in_queue.sh` |
| `cognito/mfa-find-users-with-failures/find_mfa_failures.sh` | `aws/cognito/mfa/find-users-with-failures/find_mfa_failures.sh` |
| `cognito/mfa-remove-bouncers/remove-blouncers.sh` | `aws/cognito/mfa/remove-bouncers/remove-blouncers.sh` |
| `cognito/never_logged_in.sh` | `aws/cognito/users/never_logged_in.sh` |
| `cognito/reset_password.sh` | `aws/cognito/users/reset_password.sh` |
| `cognito/ses-check-sqs.sh` | `aws/cognito/ses-bounces/ses-check-sqs.sh` |
| `cognito/ses_daily_export.py` | `aws/cognito/ses-bounces/ses_daily_export.py` |
| `cognito/unique_mfa_setting.sh` | `aws/cognito/mfa/unique_mfa_setting.sh` |
| `cognito/unique_mfa_settings_2.sh` | `aws/cognito/mfa/unique_mfa_settings_2.sh` |
| `cognito/unique_user.sh` | `aws/cognito/users/unique_user.sh` |
| `cognito/unique_users_count.txt` | `aws/cognito/reports/unique_users_count.txt` |
| `cognito/user_auth_events.sh` | `aws/cognito/users/user_auth_events.sh` |
| `cognito/users.sh` | `aws/cognito/users/users.sh` |
| `cognito/users_with_phone_who_logged_in.sh` | `aws/cognito/users/users_with_phone_who_logged_in.sh` |
| `cognito/users_without_numbers.sh` | `aws/cognito/users/users_without_numbers.sh` |
| `cognito/users_without_phone.sh` | `aws/cognito/users/users_without_phone.sh` |
| `commands.ts` | `docs/notes/commands.ts` |
| `conf` | `aws/accounts-iam/conf` |
| `configservice-resources/get-discovered-resource-counts.sh` | `aws/config/get-discovered-resource-counts.sh` |
| `securityhub/get-discovered-resource-counts.sh` | `aws/config/get-discovered-resource-counts-v2.sh` |
| `consolelog.sh` | `aws/cdk/snippets/consolelog.sh` |
| `convert/convert_json_to_sqlite.py` | `python/games-db/convert_json_to_sqlite.py` |
| `convert/correct.py` | `python/games-db/correct.py` |
| `convert/correct_games_id.py` | `python/games-db/correct_games_id.py` |
| `convert/count_gameid.py` | `python/games-db/count_gameid.py` |
| `convert/fixed_list1.txt` | `python/games-db/fixed_list1.txt` |
| `convert/games.db` | `python/games-db/games.db` |
| `convert/games_db.json` | `python/games-db/games_db.json` |
| `convert/new_sqlite_db.py` | `python/games-db/new_sqlite_db.py` |
| `convert/sqlite_queries.txt` | `python/games-db/sqlite_queries.txt` |
| `costexplorer/AwsCosts.html` | `aws/cost-explorer/web-dashboard/AwsCosts.html` |
| `costexplorer/aws-account-alias.sh` | `aws/cost-explorer/web-dashboard/aws-account-alias.sh` |
| `costexplorer/aws-clear-table.sh` | `aws/cost-explorer/web-dashboard/aws-clear-table.sh` |
| `costexplorer/aws-costs-period.sh` | `aws/cost-explorer/web-dashboard/aws-costs-period.sh` |
| `costexplorer/aws-get-costs.sh` | `aws/cost-explorer/web-dashboard/aws-get-costs.sh` |
| `costexplorer/aws-login.sh` | `aws/cost-explorer/web-dashboard/aws-login.sh` |
| `costexplorer/aws-oneline.sh` | `aws/cost-explorer/web-dashboard/aws-oneline.sh` |
| `costexplorer/index.html` | `aws/cost-explorer/web-dashboard/index.html` |
| `costexplorer/pcs-products.json` | `aws/cost-explorer/web-dashboard/pcs-products.json` |
| `costexplorer/php-account-costs-period.php` | `aws/cost-explorer/web-dashboard/php-account-costs-period.php` |
| `costexplorer/php-clear-table.php` | `aws/cost-explorer/web-dashboard/php-clear-table.php` |
| `costexplorer/php-get-costs.php` | `aws/cost-explorer/web-dashboard/php-get-costs.php` |
| `costexplorer/php-login.php` | `aws/cost-explorer/web-dashboard/php-login.php` |
| `costexplorer/x-account-id.json` | `aws/cost-explorer/web-dashboard/x-account-id.json` |
| `costexplorer/x-accountAlias.json` | `aws/cost-explorer/web-dashboard/x-accountAlias.json` |
| `costexplorer/x-outputDetail.json` | `aws/cost-explorer/web-dashboard/x-outputDetail.json` |
| `costexplorer/x-outputTotal.json` | `aws/cost-explorer/web-dashboard/x-outputTotal.json` |
| `costexplorer/x-period.json` | `aws/cost-explorer/web-dashboard/x-period.json` |
| `help/_helper-scripts/costs-get-costs.sh` | `aws/cost-explorer/costs-get-costs.sh` |
| `costs-get.sh` | `aws/cost-explorer/costs-get.sh` |
| `costs-scripts/aws-costs copy.sh` | `aws/cost-explorer/aws-costs.sh` |
| `costs-scripts/aws-costs.sh` | `aws/cost-explorer/aws-costs-v2.sh` |
| `costs-scripts/aws_test.sh` | `aws/cost-explorer/aws_test.sh` |
| `costs-scripts/cost.csv` | `aws/cost-explorer/cost.csv` |
| `costs-scripts/costexplorer-costs.sh` | `aws/cost-explorer/costexplorer-costs.sh` |
| `costs-scripts/costs-script.sh` | `aws/cost-explorer/costs-script.sh` |
| `costs-scripts/een-build.json` | `aws/cost-explorer/een-build.json` |
| `costs-scripts/get-costs-metrics.py` | `aws/cost-explorer/get-costs-metrics.py` |
| `costs-scripts/getCosts.sh` | `aws/cost-explorer/getCosts.sh` |
| `costs-scripts/template.yaml` | `aws/cost-explorer/template.yaml` |
| `costs-scripts/test.json` | `aws/cost-explorer/test.json` |
| `count-all-resources.sh` | `aws/resources-inventory/count-all-resources.sh` |
| `count-instances.sh` | `aws/ec2/instances/count-instances.sh` |
| `count-new-findings.sh` | `aws/security/securityhub/count-new-findings.sh` |
| `count_all_resources.sh` | `aws/resources-inventory/count_all_resources.sh` |
| `help/_helper-scripts/count_all_resources.sh` | `aws/resources-inventory/count_all_resources-v2.sh` |
| `create-feature-pipeline.sh` | `aws/codepipeline/create-feature-pipeline.sh` |
| `curl.sh` | `dev-tools/shell/curl.sh` |
| `delete-branch.sh` | `dev-tools/git/delete-branch.sh` |
| `describe-certificate.sh` | `aws/certificate-manager/describe-certificate.sh` |
| `securitygroups/aws-describe-network-interfaces.sh` | `aws/vpc/network-interfaces/aws-describe-network-interfaces.sh` |
| `securitygroups/004-aws-describe-network-interfaces.sh` | `aws/vpc/network-interfaces/aws-describe-network-interfaces-v2.sh` |
| `securitygroups/004-aws-describe-network-interfaces copy.sh` | `aws/vpc/network-interfaces/aws-describe-network-interfaces-v3.sh` |
| `securitygroups/aws-describe-network-interfaces-jq.sh` | `aws/vpc/network-interfaces/aws-describe-network-interfaces-jq.sh` |
| `describe-tags.sh` | `aws/elb/describe-tags.sh` |
| `destroy-feature-pipeline.sh` | `aws/codepipeline/destroy-feature-pipeline.sh` |
| `docker/docker-clean.sh` | `dev-tools/docker/docker-clean.sh` |
| `docker-clean.sh` | `dev-tools/docker/docker-clean-v2.sh` |
| `help/_helper-scripts/ec2-describe-instances.sh` | `aws/ec2/instances/ec2-describe-instances.sh` |
| `ec2-describe-instances.sh` | `aws/ec2/instances/ec2-describe-instances-v2.sh` |
| `help/_helper-scripts/ec2-get-all-instances.sh` | `aws/ec2/instances/ec2-get-all-instances.sh` |
| `ec2-get-all-instances.sh` | `aws/ec2/instances/ec2-get-all-instances-v2.sh` |
| `help/_helper-scripts/ec2-get-instance-os-info.sh` | `aws/ec2/instances/ec2-get-instance-os-info.sh` |
| `ec2-get-instance-os-info.sh` | `aws/ec2/instances/ec2-get-instance-os-info-v2.sh` |
| `ec2/accountids.sh` | `aws/ec2/instances/accountids.sh` |
| `ec2/all-instances-ec2.sh` | `aws/ec2/instances/all-instances-ec2.sh` |
| `ec2/aws-copy-ami-to-another-account.sh` | `aws/ec2/amis/aws-copy-ami-to-another-account.sh` |
| `ec2/aws-ec2-describe-security-groups.sh` | `aws/ec2/security-groups/aws-ec2-describe-security-groups.sh` |
| `ec2/aws-ec2.txt` | `aws/ec2/instances/aws-ec2.txt` |
| `ec2/aws-ecs-list.sh` | `aws/ecs-fargate/aws-ecs-list.sh` |
| `ec2/aws-share-ami.sh` | `aws/ec2/amis/aws-share-ami.sh` |
| `ec2/clean-security-group.sh` | `aws/ec2/security-groups/clean-security-group.sh` |
| `ec2/crowdstrike-check.sh` | `aws/security/crowdstrike/crowdstrike-check.sh` |
| `ec2/describe-instances.sh` | `aws/ec2/instances/describe-instances.sh` |
| `ec2/ec2-default-script.sh` | `aws/ec2/instances/ec2-default-script.sh` |
| `ec2/ec2-script.sh` | `aws/ec2/instances/ec2-script.sh` |
| `ec2/ec2-unused-security-groups.sh` | `aws/ec2/security-groups/ec2-unused-security-groups.sh` |
| `ec2/ec2-windows-turn-firewall-off.sh` | `aws/ec2/instances/ec2-windows-turn-firewall-off.sh` |
| `ec2/ecs-describe-instances.sh` | `aws/ecs-fargate/ecs-describe-instances.sh` |
| `ec2/get-instance-os.sh` | `aws/ec2/instances/get-instance-os.sh` |
| `ec2/instance-codes.sh` | `aws/ec2/instances/instance-codes.sh` |
| `ec2/list-describe-db-instances.sh` | `aws/rds/list-describe-db-instances.sh` |
| `ec2/omni.csv` | `aws/ec2/instances/omni.csv` |
| `ec2/omnichannel-791385305479.json` | `aws/ec2/instances/omnichannel-791385305479.json` |
| `ec2/prefix-list-ssm.json` | `aws/vpc/prefix-list-ssm.json` |
| `ec2/prefix-lists.json` | `aws/vpc/prefix-lists.json` |
| `ec2/prefix-lists.sh` | `aws/vpc/prefix-lists.sh` |
| `ec2/route-tables.json` | `aws/vpc/route-tables.json` |
| `ec2/route-tables.sh` | `aws/vpc/route-tables.sh` |
| `ec2/ssm-find-the-latest-ami.sh` | `aws/ec2/amis/ssm-find-the-latest-ami.sh` |
| `ec2/test.json` | `aws/ec2/instances/test.json` |
| `ecr_image_tag.sh` | `aws/ecr/ecr_image_tag.sh` |
| `empty-output.sh` | `aws/cost-explorer/report-tables/empty-output.sh` |
| `encode.py` | `python/data-tools/encode.py` |
| `exposing-lambda-secrets.sh` | `aws/security/exposed-secrets/exposing-lambda-secrets.sh` |
| `exposing-secrets.sh` | `aws/security/exposed-secrets/exposing-secrets.sh` |
| `help/_helper-scripts/exposing-secrets.sh` | `aws/security/exposed-secrets/exposing-secrets-v2.sh` |
| `falcon-crowdstrike-sensor-install.sh` | `aws/security/crowdstrike/falcon-crowdstrike-sensor-install.sh` |
| `fargate/output/tasks.txt` | `aws/ecs-fargate/output/tasks.txt` |
| `fargate/remove-task-definition copy.sh` | `aws/ecs-fargate/remove-task-definition.sh` |
| `scripts-to-remove-taskdefinition-in-aws/remove-task-definition.sh` | `aws/ecs-fargate/remove-task-definition-v2.sh` |
| `fargate/remove-task-definition.sh` | `aws/ecs-fargate/remove-task-definition-v3.sh` |
| `filters.json` | `aws/cost-explorer/filters.json` |
| `find-all-sqs.sh` | `aws/sqs/find-all-sqs.sh` |
| `find-fargate-role.sh` | `aws/ecs-fargate/find-fargate-role.sh` |
| `find-process-id.sh` | `dev-tools/local-servers/find-process-id.sh` |
| `find_mfa_settings.sh` | `aws/cognito/mfa/find_mfa_settings.sh` |
| `force-restart-ecs.sh` | `aws/ecs-fargate/force-restart-ecs.sh` |
| `get-ecr-image.sh` | `aws/ecr/get-ecr-image.sh` |
| `get-recommendations.sh` | `aws/ec2/instances/get-recommendations.sh` |
| `get-task-definitions.sh` | `aws/ecs-fargate/get-task-definitions.sh` |
| `git/git-commands.sh` | `dev-tools/git/git-commands.sh` |
| `git/git-commit-empty.sh` | `dev-tools/git/git-commit-empty.sh` |
| `git/git-commit.sh` | `dev-tools/git/git-commit.sh` |
| `git/git-delete-history.sh` | `dev-tools/git/git-delete-history.sh` |
| `git/git-merge.sh` | `dev-tools/git/git-merge.sh` |
| `git/git-rename-branch.sh` | `dev-tools/git/git-rename-branch.sh` |
| `git/git-set-author.sh` | `dev-tools/git/git-set-author.sh` |
| `github-cli.sh` | `dev-tools/git/github-cli.sh` |
| `github-find-label.sh` | `dev-tools/git/github-find-label.sh` |
| `go_flags.sh` | `dev-tools/go/go_flags.sh` |
| `grep_examples.sh` | `dev-tools/shell/grep_examples.sh` |
| `gui/lambda-source/aws.png` | `python/aws/lambda-gui/aws.png` |
| `gui/lambda-source/lambda-gui.py` | `python/aws/lambda-gui/lambda-gui.py` |
| `python_scripts/gui/lambda-source/lambda-gui.py` | `python/aws/lambda-gui/lambda-gui-v2.py` |
| `gui/lambda-source/lambda.sh` | `python/aws/lambda-gui/lambda.sh` |
| `python_scripts/gui/lambda-source/lambda.sh` | `python/aws/lambda-gui/lambda-v2.sh` |
| `help/_helper-scripts/iam-all-users.sh` | `aws/accounts-iam/iam-all-users.sh` |
| `help/_helper-scripts/iam-list-policies.sh` | `aws/accounts-iam/iam-list-policies.sh` |
| `kms-keys-describe.sh` | `aws/kms/kms-keys-describe.sh` |
| `help/_helper-scripts/lambda-describe-logs.sh` | `aws/lambda/lambda-describe-logs.sh` |
| `lambda-describe-logs.sh` | `aws/lambda/lambda-describe-logs-v2.sh` |
| `lambda/lambda-list-deprecated-runtimes.sh` | `aws/lambda/lambda-list-deprecated-runtimes.sh` |
| `lambdafunctions-list-runtime-memory.sh` | `aws/lambda/lambdafunctions-list-runtime-memory.sh` |
| `help/_helper-scripts/loadbalancer-describe-logs.sh` | `aws/elb/loadbalancer-describe-logs.sh` |
| `loadbalancer-describe-logs.sh` | `aws/elb/loadbalancer-describe-logs-v2.sh` |
| `help/_helper-scripts/queues-list-all.sh` | `aws/sqs/queues-list-all.sh` |
| `help/_helper-scripts/regions-describe.sh` | `aws/regions/regions-describe.sh` |
| `help/_helper-scripts/regions-get-regions-info.sh` | `aws/regions/regions-get-regions-info.sh` |
| `help/_helper-scripts/resources-count-all.sh` | `aws/resources-inventory/resources-count-all.sh` |
| `resources-find-all.sh` | `aws/resources-inventory/resources-find-all.sh` |
| `resources-find-and-count-all.sh` | `aws/resources-inventory/resources-find-and-count-all.sh` |
| `help/_helper-scripts/resources-get-all.sh` | `aws/resources-inventory/resources-get-all.sh` |
| `securityhub-count-findings.sh` | `aws/security/securityhub/securityhub-count-findings.sh` |
| `help/_helper-scripts/stacks-list.sh` | `aws/cloudformation/stacks-list.sh` |
| `stacks-list.sh` | `aws/cloudformation/stacks-list-v2.sh` |
| `tags-find-taggable-resources.sh` | `aws/tagging/tags-find-taggable-resources.sh` |
| `help/_helper-scripts/topics-list.sh` | `aws/sns/topics-list.sh` |
| `readme_collection/jq.md` | `dev-tools/jq/jq.md` |
| `help/jq.md` | `dev-tools/jq/jq-v2.md` |
| `iam_passrole_explained/.npmignore` | `aws/cdk/projects/iam-passrole-explained/.npmignore` |
| `iam_passrole_explained/README.md` | `aws/cdk/projects/iam-passrole-explained/README.md` |
| `iam_passrole_explained/bin/index.ts` | `aws/cdk/projects/iam-passrole-explained/bin/index.ts` |
| `iam_passrole_explained/cdk.json` | `aws/cdk/projects/iam-passrole-explained/cdk.json` |
| `iam_passrole_explained/jest.config.js` | `aws/cdk/projects/iam-passrole-explained/jest.config.js` |
| `iam_passrole_explained/lib/iam-passrole-stack.ts` | `aws/cdk/projects/iam-passrole-explained/lib/iam-passrole-stack.ts` |
| `iam_passrole_explained/package.json` | `aws/cdk/projects/iam-passrole-explained/package.json` |
| `iam_passrole_explained/test/yt-iam-passrole.test.ts` | `aws/cdk/projects/iam-passrole-explained/test/yt-iam-passrole.test.ts` |
| `iam_passrole_explained/tsconfig.json` | `aws/cdk/projects/iam-passrole-explained/tsconfig.json` |
| `images/jq.png` | `dev-tools/jq/jq.png` |
| `info-scripts/aws-get-info.sh` | `aws/accounts-iam/account-info/aws-get-info.sh` |
| `info-scripts/aws-info-v2.sh` | `aws/accounts-iam/account-info/aws-info-v2.sh` |
| `info-scripts/aws-info.sh` | `aws/accounts-iam/account-info/aws-info.sh` |
| `info-scripts/bash-scripts.sh` | `aws/accounts-iam/account-info/bash-scripts.sh` |
| `install-software/test.sh` | `system/install-software/test.sh` |
| `install-software/software.sh` | `system/install-software/software.sh` |
| `install-software/software_extended.sh` | `system/install-software/software_extended.sh` |
| `jq/jq-help.txt` | `dev-tools/jq/jq-help.txt` |
| `jq/jq-skills.sh` | `dev-tools/jq/jq-skills.sh` |
| `kibana/kibana-search.txt` | `aws/opensearch/kibana-search.txt` |
| `kibana/opensearch-example.txt` | `aws/opensearch/opensearch-example.txt` |
| `lambda/aws-lambda-list-runtimes-1.sh` | `aws/lambda/aws-lambda-list-runtimes-1.sh` |
| `lambda/008-aws-lambda-list-runtimes-1 copy.sh` | `aws/lambda/aws-lambda-list-runtimes-1-v2.sh` |
| `lambda/aws-lambda-list-runtimes.sh` | `aws/lambda/aws-lambda-list-runtimes.sh` |
| `lambda/009-aws-lambda-list-runtimes.sh` | `aws/lambda/aws-lambda-list-runtimes-v2.sh` |
| `lambda/009-aws-lambda-list-runtimes copy.sh` | `aws/lambda/aws-lambda-list-runtimes-v3.sh` |
| `lambda/aws-lambda-exposing-secrets.sh` | `aws/lambda/aws-lambda-exposing-secrets.sh` |
| `lambda/clean-lambdas.py` | `aws/lambda/clean-lambdas.py` |
| `lambda/event-ssm.json` | `aws/lambda/event-ssm.json` |
| `lambda/setup-ubuntu-node-manual.sh` | `aws/lambda/setup-ubuntu-node-manual.sh` |
| `lambda/test_go_lambda.sh` | `aws/lambda/test_go_lambda.sh` |
| `lambda/test_lambda.sh` | `aws/lambda/test_lambda.sh` |
| `lambda/update-ssm-parameter-lambda/main.go` | `aws/lambda/update-ssm-parameter-lambda/main.go` |
| `list-all-pipelines-file-version.sh` | `aws/codepipeline/list-all-pipelines-file-version.sh` |
| `list-all-pipelines.sh` | `aws/codepipeline/list-all-pipelines.sh` |
| `list-instances.sh` | `aws/ec2/instances/list-instances.sh` |
| `loggroups-put-retentionperiod-share.sh` | `aws/cloudwatch/logs/loggroups-put-retentionperiod-share.sh` |
| `loggroups/aws-query-logs.sh` | `aws/cloudwatch/logs/aws-query-logs.sh` |
| `loggroups/loggroups-count-retention.sh` | `aws/cloudwatch/logs/loggroups-count-retention.sh` |
| `loggroups/loggroups_set_retention_period.py` | `aws/cloudwatch/logs/loggroups_set_retention_period.py` |
| `resources-details.sh` | `aws/resources-inventory/resources-details.sh` |
| `logic_in_progress/resources-details.sh` | `aws/resources-inventory/resources-details-v2.sh` |
| `logic_in_progress/restore-daily.sh` | `aws/cost-explorer/report-tables/restore-daily.sh` |
| `logic_in_progress/restore-drift.sh` | `aws/cost-explorer/report-tables/restore-drift.sh` |
| `logic_in_progress/restore-forecast.sh` | `aws/cost-explorer/report-tables/restore-forecast.sh` |
| `logic_in_progress/restore-month.sh` | `aws/cost-explorer/report-tables/restore-month.sh` |
| `logic_in_progress/restore.sh` | `aws/cost-explorer/report-tables/restore.sh` |
| `tags_test.sh` | `aws/tagging/tags_test.sh` |
| `logs.sh` | `aws/projects/ubuntu-hup/network-testing/logs.sh` |
| `mac/disable-ds-store-files` | `system/mac/disable-ds-store-files` |
| `mac/get-file-qlmanage.sh` | `system/mac/get-file-qlmanage.sh` |
| `mac/kil-all-ports-on-mac.txt` | `system/mac/kil-all-ports-on-mac.txt` |
| `mac/mac-set-up-certs.sh` | `system/mac/mac-set-up-certs.sh` |
| `maintenance/css/banner-db.css` | `apps/maintenance-dashboard/css/banner-db.css` |
| `maintenance/css/main-db.css` | `apps/maintenance-dashboard/css/main-db.css` |
| `maintenance/css/main.css` | `apps/maintenance-dashboard/css/main.css` |
| `maintenance/css/php.css` | `apps/maintenance-dashboard/css/php.css` |
| `maintenance/css/popup.css` | `apps/maintenance-dashboard/css/popup.css` |
| `maintenance/css/resize.css` | `apps/maintenance-dashboard/css/resize.css` |
| `maintenance/css/restart.css` | `apps/maintenance-dashboard/css/restart.css` |
| `maintenance/logic/_chmod.sh` | `apps/maintenance-dashboard/logic/_chmod.sh` |
| `maintenance/logic/_convert_ico/bc250-bazzite-test.ico` | `apps/maintenance-dashboard/logic/_convert_ico/bc250-bazzite-test.ico` |
| `maintenance/logic/_convert_ico/bc250-bazzite-test.png` | `apps/maintenance-dashboard/logic/_convert_ico/bc250-bazzite-test.png` |
| `maintenance/logic/_resize/resized/bc250-bazzite-test.png` | `apps/maintenance-dashboard/logic/_resize/resized/bc250-bazzite-test.png` |
| `maintenance/logic/_resize/bc250-bazzite-test.png` | `apps/maintenance-dashboard/logic/_resize/bc250-bazzite-test.png` |
| `maintenance/logic/convert_bazzite.sh` | `apps/maintenance-dashboard/logic/convert_bazzite.sh` |
| `maintenance/logic/convert_ico.ps1` | `apps/maintenance-dashboard/logic/convert_ico.ps1` |
| `maintenance/logic/convert_ico.sh` | `apps/maintenance-dashboard/logic/convert_ico.sh` |
| `maintenance/logic/fargate.sh` | `apps/maintenance-dashboard/logic/fargate.sh` |
| `maintenance/logic/networktest.sh` | `apps/maintenance-dashboard/logic/networktest.sh` |
| `maintenance/logic/profiles.sh` | `apps/maintenance-dashboard/logic/profiles.sh` |
| `maintenance/logic/resize_bazzite.sh` | `apps/maintenance-dashboard/logic/resize_bazzite.sh` |
| `maintenance/logic/resize_images_im.ps1` | `apps/maintenance-dashboard/logic/resize_images_im.ps1` |
| `maintenance/logic/resize_images_im.sh` | `apps/maintenance-dashboard/logic/resize_images_im.sh` |
| `maintenance/logic/restart-php.sh` | `apps/maintenance-dashboard/logic/restart-php.sh` |
| `maintenance/logic/speedtest.sh` | `apps/maintenance-dashboard/logic/speedtest.sh` |
| `maintenance/logic/update.sh` | `apps/maintenance-dashboard/logic/update.sh` |
| `maintenance/maintenance.html` | `apps/maintenance-dashboard/maintenance.html` |
| `maintenance/php/index.php` | `apps/maintenance-dashboard/php/index.php` |
| `maintenance/php/networktest.php` | `apps/maintenance-dashboard/php/networktest.php` |
| `maintenance/php/resize.php` | `apps/maintenance-dashboard/php/resize.php` |
| `maintenance/php/restart.php` | `apps/maintenance-dashboard/php/restart.php` |
| `maintenance/php/speedtest.php` | `apps/maintenance-dashboard/php/speedtest.php` |
| `maintenance/php/update.php` | `apps/maintenance-dashboard/php/update.php` |
| `maintenance/php/versions.php` | `apps/maintenance-dashboard/php/versions.php` |
| `make-diagram.sh` | `aws/cdk/diagrams/make-diagram.sh` |
| `make-extended-diagram.sh` | `aws/cdk/diagrams/make-extended-diagram.sh` |
| `migration.sh` | `dev-tools/git/migration.sh` |
| `navigate-s3-bucket.sh` | `aws/s3/navigate-s3-bucket.sh` |
| `network-testing/domain-name.txt` | `aws/projects/ubuntu-hup/network-testing/domain-name.txt` |
| `network-testing/lsof-lvk-be-ec2.txt` | `aws/projects/ubuntu-hup/network-testing/lsof-lvk-be-ec2.txt` |
| `network-testing/network-testing-lsof-man.hcl` | `aws/projects/ubuntu-hup/network-testing/network-testing-lsof-man.hcl` |
| `new-ssh-keys.sh` | `dev-tools/shell/new-ssh-keys.sh` |
| `nodejs-loglevel-warning-fix.txt` | `dev-tools/node-npm/nodejs-loglevel-warning-fix.txt` |
| `openssl.sh` | `dev-tools/shell/openssl.sh` |
| `patches.sh` | `aws/ssm/patches.sh` |
| `photoshop-rounded-corners.md` | `docs/misc/photoshop-rounded-corners.md` |
| `pipeline-build/dashboard-build.sh` | `aws/codepipeline/pipeline-build/dashboard-build.sh` |
| `pipeline-build/dashboard-deploy.sh` | `aws/codepipeline/pipeline-build/dashboard-deploy.sh` |
| `pipeline-build/snyk-iac-scan.sh` | `security/snyk/snyk-iac-scan.sh` |
| `policies/chatbot-sns-encrypted.yml` | `aws/sns/chatbot-sns-encrypted.yml` |
| `policies/file_owner.json` | `aws/s3/file_owner.json` |
| `progresbar-shell.sh` | `dev-tools/shell/progresbar-shell.sh` |
| `ps5-info.md` | `docs/misc/ps5-info.md` |
| `purge_scripts/sns-delete.sh` | `aws/purge/sns-delete.sh` |
| `python_scripts/requirements.txt` | `python/requirements-v2.txt` |
| `python_scripts/codebuild_report.py` | `python/aws/codebuild_report.py` |
| `python_scripts/convert_heic.py` | `python/image-tools/convert_heic.py` |
| `python_scripts/convert_image.py` | `python/image-tools/convert_image.py` |
| `python_scripts/csv-to-json.py` | `python/data-tools/csv-to-json.py` |
| `python_scripts/distr_cross_reference/crossreference.py` | `python/aws/distr-cross-reference/crossreference.py` |
| `python_scripts/distr_cross_reference/lambdas/lambda-distr.sh` | `python/aws/distr-cross-reference/lambdas/lambda-distr.sh` |
| `python_scripts/distr_cross_reference/logs/logs-distr-prod.sh` | `python/aws/distr-cross-reference/logs/logs-distr-prod.sh` |
| `python_scripts/epoch-convert.py` | `python/data-tools/epoch-convert.py` |
| `python_scripts/extract_unique_data.py` | `python/data-tools/extract_unique_data.py` |
| `python_scripts/extract_user_agent.py` | `python/data-tools/extract_user_agent.py` |
| `python_scripts/extraxt_user_agent_new..py` | `python/data-tools/extraxt_user_agent_new..py` |
| `python_scripts/list-compliance-summaries.py` | `python/aws/list-compliance-summaries.py` |
| `python_scripts/list-resource-compliance-summaries.py` | `python/aws/list-resource-compliance-summaries.py` |
| `python_scripts/random-image.py` | `python/image-tools/random-image.py` |
| `python_scripts/readme.md` | `python/python-venv-notes.md` |
| `random-stuff/costs.csv` | `aws/cost-explorer/costs.csv` |
| `random-stuff/csvToJson.js` | `dev-tools/javascript/csvToJson.js` |
| `random-stuff/debug_renovate.md` | `docs/notes/debug_renovate.md` |
| `rapid7-agent-install.sh` | `aws/security/rapid7/rapid7-agent-install.sh` |
| `rapid7-check-if-installed.sh` | `aws/security/rapid7/rapid7-check-if-installed.sh` |
| `rds/096-aws-rds.sh` | `aws/rds/aws-rds.sh` |
| `rds/aws-rds.txt` | `aws/rds/aws-rds.txt` |
| `rds/rds-engine-se.sh` | `aws/rds/rds-engine-se.sh` |
| `rds/rds-options-lvk-be.sh` | `aws/rds/rds-options-lvk-be.sh` |
| `rds/rds-options-lvk-nl.sh` | `aws/rds/rds-options-lvk-nl.sh` |
| `rds/rds-options-paradise.sh` | `aws/rds/rds-options-paradise.sh` |
| `rds/rds-options.sh` | `aws/rds/rds-options.sh` |
| `rds/rds-properties-lvk-nl.sh` | `aws/rds/rds-properties-lvk-nl.sh` |
| `readme_collection/README-ASSERTIONS.md` | `docs/README-ASSERTIONS.md` |
| `readme_collection/README-AWK.md` | `docs/README-AWK.md` |
| `readme_collection/README-AWS-BACKUP.md` | `docs/README-AWS-BACKUP.md` |
| `readme_collection/README-AWS-CANONICAL-USER-ID.md` | `docs/README-AWS-CANONICAL-USER-ID.md` |
| `readme_collection/README-AWS-CDK-TOOLKIT.md` | `docs/README-AWS-CDK-TOOLKIT.md` |
| `readme_collection/README-AWS-CERTIFICATEMANAGER.md` | `docs/README-AWS-CERTIFICATEMANAGER.md` |
| `readme_collection/README-AWS-CLI.md` | `docs/README-AWS-CLI.md` |
| `readme_collection/README-AWS-EC2-PROBLEMS.md` | `docs/README-AWS-EC2-PROBLEMS.md` |
| `readme_collection/README-AWS-EC2.md` | `docs/README-AWS-EC2.md` |
| `readme_collection/README-AWS-SECURITYHUB.md` | `docs/README-AWS-SECURITYHUB.md` |
| `readme_collection/README-BASH-SHELL.md` | `docs/README-BASH-SHELL.md` |
| `readme_collection/README-BITBUCKET.md` | `docs/README-BITBUCKET.md` |
| `readme_collection/README-CDK-COMMANDS.md` | `docs/README-CDK-COMMANDS.md` |
| `readme_collection/README-CDK-CORE.md` | `docs/README-CDK-CORE.md` |
| `readme_collection/README-CDK-DASHBOARD.md` | `docs/README-CDK-DASHBOARD.md` |
| `readme_collection/README-CDK-DEBUG.md` | `docs/README-CDK-DEBUG.md` |
| `readme_collection/README-CDK-TEMPLATES.md` | `docs/README-CDK-TEMPLATES.md` |
| `readme_collection/README-CDK.md` | `docs/README-CDK.md` |
| `readme_collection/README-CDK2.md` | `docs/README-CDK2.md` |
| `readme_collection/README-CHATBOT.md` | `docs/README-CHATBOT.md` |
| `readme_collection/README-CLOUD-INVENTORY.md` | `docs/README-CLOUD-INVENTORY.md` |
| `readme_collection/README-CLOUDWATCH-DASHBOARD.md` | `docs/README-CLOUDWATCH-DASHBOARD.md` |
| `readme_collection/README-CLOUDWATCH.md` | `docs/README-CLOUDWATCH.md` |
| `readme_collection/README-CODEPIPELINE.md` | `docs/README-CODEPIPELINE.md` |
| `readme_collection/README-CODEPIPELINES.md` | `docs/README-CODEPIPELINES.md` |
| `readme_collection/README-CROSS-ACCOUNT.md` | `docs/README-CROSS-ACCOUNT.md` |
| `readme_collection/README-CROWDSTRIKE.md` | `docs/README-CROWDSTRIKE.md` |
| `readme_collection/README-DASHBOARD_AND_SLACK.md` | `docs/README-DASHBOARD_AND_SLACK.md` |
| `readme_collection/README-DIAGRAMS.md` | `docs/README-DIAGRAMS.md` |
| `readme_collection/README-DISTRIBUTIE.md` | `docs/README-DISTRIBUTIE.md` |
| `readme_collection/README-DOCKER.md` | `docs/README-DOCKER.md` |
| `readme_collection/README-DOCKER2.md` | `docs/README-DOCKER2.md` |
| `readme_collection/README-GIT-COMMANDS.md` | `docs/README-GIT-COMMANDS.md` |
| `readme_collection/README-GO-SERVER-TEST.md` | `docs/README-GO-SERVER-TEST.md` |
| `readme_collection/README-HTTP-SERVER.md` | `docs/README-HTTP-SERVER.md` |
| `readme_collection/README-IAM-POLICIES.md` | `docs/README-IAM-POLICIES.md` |
| `readme_collection/README-INTEG.KEY-SHARING.LIT.md` | `docs/README-INTEG.KEY-SHARING.LIT.md` |
| `readme_collection/README-JAVASCRIPT-EXAMPLES.md` | `docs/README-JAVASCRIPT-EXAMPLES.md` |
| `readme_collection/README-JQ.md` | `docs/README-JQ.md` |
| `readme_collection/README-KMS.md` | `docs/README-KMS.md` |
| `readme_collection/README-MACBOOK.md` | `docs/README-MACBOOK.md` |
| `readme_collection/README-MEDIA-SCRIPTS.md` | `docs/README-MEDIA-SCRIPTS.md` |
| `readme_collection/README-NEW-CDK-APP.md` | `docs/README-NEW-CDK-APP.md` |
| `readme_collection/README-NPM-FIND-OUTDATED-PACKAGES.md` | `docs/README-NPM-FIND-OUTDATED-PACKAGES.md` |
| `readme_collection/README-OPENSEARCH.md` | `docs/README-OPENSEARCH.md` |
| `readme_collection/README-ORACLE-WINDOWS-AMI.md` | `docs/README-ORACLE-WINDOWS-AMI.md` |
| `readme_collection/README-PODMAN.md` | `docs/README-PODMAN.md` |
| `readme_collection/README-RED.md` | `docs/README-RED.md` |
| `readme_collection/README-RUN-BROWSER-THROUGH-SHELL.md` | `docs/README-RUN-BROWSER-THROUGH-SHELL.md` |
| `readme_collection/README-SCRIPTS.md` | `docs/README-SCRIPTS.md` |
| `readme_collection/README-SERVERS-AND-PORTS.md` | `docs/README-SERVERS-AND-PORTS.md` |
| `readme_collection/README-SNS-SUBSCRIPTIONS.md` | `docs/README-SNS-SUBSCRIPTIONS.md` |
| `readme_collection/README-SNYK-IAC.md` | `docs/README-SNYK-IAC.md` |
| `readme_collection/README-SNYK.md` | `docs/README-SNYK.md` |
| `readme_collection/README-SNYK1.md` | `docs/README-SNYK1.md` |
| `readme_collection/README-STACK-STATUS.md` | `docs/README-STACK-STATUS.md` |
| `readme_collection/README-SUDO.md` | `docs/README-SUDO.md` |
| `readme_collection/README-SYSTEM-SCRIPTS.md` | `docs/README-SYSTEM-SCRIPTS.md` |
| `readme_collection/README-TAGGING.md` | `docs/README-TAGGING.md` |
| `readme_collection/README-TYPESCRIPT.md` | `docs/README-TYPESCRIPT.md` |
| `readme_collection/README-lib.es5.d.ts` | `docs/README-lib.es5.d.ts` |
| `readme_collection/README.md` | `docs/README.md` |
| `readme_collection/aws-assume-flags.md` | `docs/aws-assume-flags.md` |
| `readme_collection/aws-ec2-problems.pdf` | `docs/aws-ec2-problems.pdf` |
| `readme_collection/docker-aws.txt` | `docs/docker-aws.txt` |
| `readme_collection/readme-npm.md` | `docs/readme-npm.md` |
| `readme_collection/the-aws-quiz-(1).md` | `docs/the-aws-quiz-(1).md` |
| `readme_collection/the-aws-quiz-(2).md` | `docs/the-aws-quiz-(2).md` |
| `regions/describe-regions.sh` | `aws/regions/describe-regions.sh` |
| `regions/which-region.sh` | `aws/regions/which-region.sh` |
| `remove-deprecated-packages.sh` | `dev-tools/node-npm/remove-deprecated-packages.sh` |
| `remove-recovery-points.sh` | `aws/backup/remove-recovery-points.sh` |
| `remove_ds_store.sh` | `system/mac/remove_ds_store.sh` |
| `resource-count.txt` | `aws/resources-inventory/resource-count.txt` |
| `resourcetypes/aws-list-of-service-principals-and-resources.sh` | `aws/resources-inventory/aws-list-of-service-principals-and-resources.sh` |
| `resourcetypes/aws-resource-types-for-aws-config.txt` | `aws/resources-inventory/aws-resource-types-for-aws-config.txt` |
| `route53/route53-list-recordsets.sh` | `aws/route53/route53-list-recordsets.sh` |
| `route53/route53-recordset.json` | `aws/route53/route53-recordset.json` |
| `securityhub/count-all-findings.sh` | `aws/security/securityhub/count-all-findings.sh` |
| `scripts-securityhub/count-all-findings.sh` | `aws/security/securityhub/count-all-findings-v2.sh` |
| `securityhub/count-resources.sh` | `aws/security/securityhub/count-resources.sh` |
| `scripts-securityhub/count-resources.sh` | `aws/security/securityhub/count-resources-v2.sh` |
| `securityhub/findings.sh` | `aws/security/securityhub/findings.sh` |
| `secrets-manager/secretsmanager.sh` | `aws/secrets-manager/secretsmanager.sh` |
| `security/aws-exposing-secrets-2.sh` | `aws/security/exposed-secrets/aws-exposing-secrets-2.sh` |
| `security/aws-exposing-secrets.sh` | `aws/security/exposed-secrets/aws-exposing-secrets.sh` |
| `security/code-vulnerabilities-report.sh` | `security/snyk/code-vulnerabilities-report.sh` |
| `security/iac-compliance-report.sh` | `security/snyk/iac-compliance-report.sh` |
| `security/oss-vulnerabilities-report.sh` | `security/snyk/oss-vulnerabilities-report.sh` |
| `security/snyk-log4shell.txt` | `security/snyk/snyk-log4shell.txt` |
| `security/snyk-org.sh` | `security/snyk/snyk-org.sh` |
| `security/snyk-scan-new.sh` | `security/snyk/snyk-scan-new.sh` |
| `security/snyk-scan.sh` | `security/snyk/snyk-scan.sh` |
| `security/snyk-test.sh` | `security/snyk/snyk-test.sh` |
| `security/vulnerabilities-report.sh` | `security/snyk/vulnerabilities-report.sh` |
| `securitygroups/003-aws-unused-securitygroups.sh` | `aws/ec2/security-groups/aws-unused-securitygroups.sh` |
| `securitygroups/003-aws-unused-securitygroups copy.sh` | `aws/ec2/security-groups/aws-unused-securitygroups-v2.sh` |
| `securitygroups/aws-unused-securitygroups.sh` | `aws/ec2/security-groups/aws-unused-securitygroups-v3.sh` |
| `securitygroups/aws-unused-security-groups.sh` | `aws/ec2/security-groups/aws-unused-security-groups.sh` |
| `securitygroups/secgroup.json` | `aws/ec2/security-groups/secgroup.json` |
| `securitygroups/security-groups.sh` | `aws/ec2/security-groups/security-groups.sh` |
| `securityhub/RESOURCES-OPLAGE.json` | `aws/security/securityhub/RESOURCES-OPLAGE.json` |
| `securityhub/RESOURCES.txt` | `aws/security/securityhub/RESOURCES.txt` |
| `securityhub/only-count-findings.sh` | `aws/security/securityhub/only-count-findings.sh` |
| `securityhub/securityhub.sh` | `aws/security/securityhub/securityhub.sh` |
| `service-quotas.sh` | `aws/service-quotas/service-quotas.sh` |
| `sftp-scripts/sftp-test.sh` | `aws/transfer-family/sftp-test.sh` |
| `sns/list-topics.sh` | `aws/sns/list-topics.sh` |
| `sqs-delete-queue.sh` | `aws/sqs/sqs-delete-queue.sh` |
| `sqs/002-aws-sqs-list-all-queues.sh` | `aws/sqs/aws-sqs-list-all-queues.sh` |
| `sqs/aws-sqs-list-all-queues.sh` | `aws/sqs/aws-sqs-list-all-queues-v2.sh` |
| `sqs/empty-sqs-queue.txt` | `aws/sqs/empty-sqs-queue.txt` |
| `stacks/aws-list-stacks.sh` | `aws/cloudformation/aws-list-stacks.sh` |
| `stacks/aws-stack-info.sh` | `aws/cloudformation/aws-stack-info.sh` |
| `start-stop-reboot-instances.sh` | `aws/ec2/instances/start-stop-reboot-instances.sh` |
| `stop-ecs-service.sh` | `aws/ecs-fargate/stop-ecs-service.sh` |
| `stop-go-server.sh` | `dev-tools/local-servers/stop-go-server.sh` |
| `stop-php-server.sh` | `dev-tools/local-servers/stop-php-server.sh` |
| `tagging/AWS-find-untagged-resources.sh` | `aws/tagging/AWS-find-untagged-resources.sh` |
| `tagging/get-untagged-resources.sh` | `aws/tagging/get-untagged-resources.sh` |
| `tagging/tags-resources.sh` | `aws/tagging/tags-resources.sh` |
| `test.sh` | `dev-tools/shell/test.sh` |
| `transfer-family-sftp.sh` | `aws/transfer-family/transfer-family-sftp.sh` |
| `ubuntu/CDK_TEST/ParadiseProdBackupVaultStack-ext.png` | `aws/projects/ubuntu-hup/CDK_TEST/ParadiseProdBackupVaultStack-ext.png` |
| `ubuntu/CDK_TEST/ParadiseProdImageBuilderBucketStack-ext.png` | `aws/projects/ubuntu-hup/CDK_TEST/ParadiseProdImageBuilderBucketStack-ext.png` |
| `ubuntu/CDK_TEST/ParadiseProdImageBuilderStack-ext.png` | `aws/projects/ubuntu-hup/CDK_TEST/ParadiseProdImageBuilderStack-ext.png` |
| `ubuntu/CDK_TEST/ParadiseProdUbuntuStackForHUP-ext.png` | `aws/projects/ubuntu-hup/CDK_TEST/ParadiseProdUbuntuStackForHUP-ext.png` |
| `ubuntu/CDK_TEST/make-extended-diagram.sh` | `aws/projects/ubuntu-hup/CDK_TEST/make-extended-diagram.sh` |
| `ubuntu/build-ami-manual/hup-create-ami.sh` | `aws/projects/ubuntu-hup/build-ami-manual/hup-create-ami.sh` |
| `ubuntu/build-ami-manual/hup-create-ssm-parameter.sh` | `aws/projects/ubuntu-hup/build-ami-manual/hup-create-ssm-parameter.sh` |
| `ubuntu/build-ami-manual/hup-delete-ami.sh` | `aws/projects/ubuntu-hup/build-ami-manual/hup-delete-ami.sh` |
| `ubuntu/build-ami-manual/hup-test-custom-ami.sh` | `aws/projects/ubuntu-hup/build-ami-manual/hup-test-custom-ami.sh` |
| `ubuntu/build-ami-manual/manual-build-the-ami.md` | `aws/projects/ubuntu-hup/build-ami-manual/manual-build-the-ami.md` |
| `ubuntu/build-ami-manual/ssh-create-keypair.sh` | `aws/projects/ubuntu-hup/build-ami-manual/ssh-create-keypair.sh` |
| `ubuntu/build.sh` | `aws/projects/ubuntu-hup/build.sh` |
| `ubuntu/describe-instances.sh` | `aws/projects/ubuntu-hup/describe-instances.sh` |
| `ubuntu/ec2-old-tests/hup-acc-connect.sh` | `aws/projects/ubuntu-hup/ec2-old-tests/hup-acc-connect.sh` |
| `ubuntu/ec2-old-tests/hup-acc-ssh-connect.sh` | `aws/projects/ubuntu-hup/ec2-old-tests/hup-acc-ssh-connect.sh` |
| `ubuntu/ec2-old-tests/test-connections-new.sh` | `aws/projects/ubuntu-hup/ec2-old-tests/test-connections-new.sh` |
| `ubuntu/ec2-old-tests/test-connections-old.sh` | `aws/projects/ubuntu-hup/ec2-old-tests/test-connections-old.sh` |
| `ubuntu/ec2-old-tests/test-connections-old.yaml` | `aws/projects/ubuntu-hup/ec2-old-tests/test-connections-old.yaml` |
| `ubuntu/ec2-tests/set-tags.yaml` | `aws/projects/ubuntu-hup/ec2-tests/set-tags.yaml` |
| `ubuntu/ec2-tests/setup-ubuntu-node-manual.sh` | `aws/projects/ubuntu-hup/ec2-tests/setup-ubuntu-node-manual.sh` |
| `ubuntu/ec2-tests/setup-ubuntu-node.yaml` | `aws/projects/ubuntu-hup/ec2-tests/setup-ubuntu-node.yaml` |
| `ubuntu/ec2-tests/test-connections.sh` | `aws/projects/ubuntu-hup/ec2-tests/test-connections.sh` |
| `ubuntu/ec2-tests/test-connections.yaml` | `aws/projects/ubuntu-hup/ec2-tests/test-connections.yaml` |
| `ubuntu/ec2-tests/test-ubuntu-node.sh` | `aws/projects/ubuntu-hup/ec2-tests/test-ubuntu-node.sh` |
| `ubuntu/ec2-tests/test-ubuntu-node.yaml` | `aws/projects/ubuntu-hup/ec2-tests/test-ubuntu-node.yaml` |
| `ubuntu/ec2-tests/tests-private-ip.sh` | `aws/projects/ubuntu-hup/ec2-tests/tests-private-ip.sh` |
| `ubuntu/ec2-tests/tests-rds-private-ip.sh` | `aws/projects/ubuntu-hup/ec2-tests/tests-rds-private-ip.sh` |
| `ubuntu/get-all-instances.sh` | `aws/projects/ubuntu-hup/get-all-instances.sh` |
| `ubuntu_setup/ssm-connect.sh` | `aws/projects/ubuntu-hup/ssm-connect.sh` |
| `ubuntu/ssm-connect.sh` | `aws/projects/ubuntu-hup/ssm-connect-v2.sh` |
| `ubuntu/start-stop-reboot-instances.sh` | `aws/projects/ubuntu-hup/start-stop-reboot-instances.sh` |
| `ubuntu/test_lambda.sh` | `aws/projects/ubuntu-hup/test_lambda.sh` |
| `ubuntu/troubleshoot.sh` | `aws/projects/ubuntu-hup/troubleshoot.sh` |
| `ubuntu_setup/test-connections.sh` | `aws/projects/ubuntu-hup/test-connections.sh` |
| `ubuntu_setup/tests-private-ip.sh` | `aws/projects/ubuntu-hup/tests-private-ip.sh` |
| `vpc/cidr-block.json` | `aws/vpc/cidr-block.json` |
| `vpc/vpc-cidr.sh` | `aws/vpc/vpc-cidr.sh` |
| `vpc/vpc-subnet-type.sh` | `aws/vpc/vpc-subnet-type.sh` |
| `vpc/vpc-subnets.sh` | `aws/vpc/vpc-subnets.sh` |
| `windows/prompt-yesno.sh` | `system/windows/prompt-yesno.sh` |
| `windows/windows-cmd.txt` | `system/windows/windows-cmd.txt` |
| `windows/windows-ipconfig.txt` | `system/windows/windows-ipconfig.txt` |
