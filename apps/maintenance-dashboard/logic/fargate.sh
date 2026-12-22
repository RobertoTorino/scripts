#!/bin/sh
# For aws cli debug use: aws "command" --debug.

alias assume="source assume"
PROFILE="SANDBOX-ADMIN CENTRAL-ADMIN OPLAGE-ADMIN LVK-PROD-ADMIN CENTRAL-288936206047 OPLAGE-978605098368 TELEPHONY-284669853159 CSS-PROD-037525244008 CSS-NONPROD-009919116310
CSS-BUILD-144590576402 DISTRIBUTIE-769369456184 PARADISE-PROD-691915824634 PARADISE-NONPROD-715510619576 IDE-PROD-179998496726
IDE-NONPROD-251435566196 IDE-BUILD-277447108860 LVK-PROD-314842100699 LVK-NONPROD-801408737207 LVK-BUILD-035288788583
MONITORING-PROD-912801296442 MONITORING-NONPROD-962625847340"

# Display menu to the user
select profile in $PROFILE; do
case $profile in
SANDBOX-ADMIN|CENTRAL-ADMIN|OPLAGE-ADMIN|LVK-PROD-ADMIN| \
CENTRAL-288936206047|OPLAGE-978605098368|TELEPHONY-284669853159|CSS-PROD-037525244008|CSS-NONPROD-009919116310| \
CSS-BUILD-144590576402|DISTRIBUTIE-769369456184|PARADISE-PROD-691915824634|PARADISE-NONPROD-715510619576|IDE-PROD-179998496726| \
IDE-NONPROD-251435566196|IDE-BUILD-277447108860|LVK-PROD-314842100699|LVK-NONPROD-801408737207|LVK-BUILD-035288788583| \
MONITORING-PROD-912801296442|MONITORING-NONPROD-962625847340)


DATE=$( date +%Y-%m-%d-%H:%M:%S )

echo "$DATE"
echo "You selected profile: $profile"

# Service profile.
ASSUMECS=$( `assume -s ecs "$profile"` )

if ! "$ASSUMECS"; then { echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403.
! Api error ForbiddenException: No access.
! Check your profiles in .aws/config You are not authorized or not logged in to this account!  " ; exit 1; }
fi

## Set terminal profile.
if ! assume "$profile"; then { echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403. ! Api error ForbiddenException: No access.
! Check your profiles in .aws/config You are not authorized or not logged in to this account!" ; exit 1; }
fi

printf '%.s─' $(seq 1 $(tput cols))

echo

break
;;
*)
echo "You selected an invalid profile. Please select a valid profile."
;;
esac
done


