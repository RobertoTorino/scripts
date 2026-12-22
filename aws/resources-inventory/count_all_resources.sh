#!/bin/sh
# count resources

aws configservice get-discovered-resource-counts > resources.json
awk '{$1=$1};/"totalDiscoveredResources":|"resourceType":|"count":/' resources.json > resources.txt ;
echo
awk '/"totalDiscoveredResources"/' resources.txt

sleep 30
kill -9 $PPID

