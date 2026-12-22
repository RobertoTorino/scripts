#!/bin/sh

# https://docs.commonfate.io/granted/getting-started
alias assume="source assume"
PROFILE="LVK-PROD-314842100699 DISTRIBUTIE-769369456184 PARADISE-PROD-691915824634 PARADISE-NONPROD-715510619576"

select profile in $PROFILE; do
case $profile in
case $profile in
LVK-PROD-314842100699| \
DISTRIBUTIE-769369456184|PARADISE-PROD-691915824634|PARADISE-NONPROD-715510619576)

if ! assume -c "$profile"; then { echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403.
! Api error ForbiddenException: No access.
! Check your profiles in .aws/config You are not authorized or not logged in to this account!  " ; exit 1; }
fi

if ! assume "$profile"; then { echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403. ! Api error ForbiddenException: No access.
! Check your profiles in .aws/config You are not authorized or not logged in to this account!" ; exit 1; }
fi

	break
		;;
          *)
echo "You selected an invalid profile. Please select a valid profile."
		;;
	esac
done
