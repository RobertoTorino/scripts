#!/bin/sh

# https://docs.commonfate.io/granted/getting-started
alias assume="source assume"
PROFILE="LVK-PROD-314842100699 DISTRIBUTIE-769369456184 PARADISE-PROD-691915824634 PARADISE-NONPROD-715510619576"

# Display menu to the user
select profile in $PROFILE; do
case $profile in
LVK-PROD-314842100699|TELEPHONY-284669853159| \
CSS-PROD-037525244008|CSS-NONPROD-009919116310|CSS-BUILD-144590576402| \
DISTRIBUTIE-769369456184|PARADISE-PROD-691915824634|PARADISE-NONPROD-715510619576| \
IDE-PROD-179998496726|IDE-NONPROD-251435566196|IDE-BUILD-277447108860| \
MONITORING-PROD-912801296442|MONITORING-NONPROD-962625847340|CENTRAL-288936206047)

if ! assume "$profile"; then
    echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403. ! Api error ForbiddenException: No access.
!Check your profiles in .aws/config. You are not authorized or not logged in to this account!"
    exit 1
fi

aws service-quotas list-service-quotas \
    --service-code s3 \
    --output json > "$profile"-all-service-quotas.json

aws service-quotas get-service-quota \
    --service-code ec2 \
    --quota-code L-1216C47A \
    --output json > "$profile"-service-quota.json

aws service-quotas list-services --output json > "$profile"-service-quotas-services.json

break
;;
*)
echo "Invalid AWS profile. Please select a valid AWS profile."
;;
esac
done

aws service-quotas list-service-quotas
aws get-aws-default-service-quota --service-code s3
