#!/bin/bash
# for debug use: aws "command" --debug

echo
DATEANDTIME=$(date)
echo -e "THE CURRENT DATE AND TIME IS $DATEANDTIME"
# echo ; printf "THE CURRENT WORKING DIRECTORY IS: "; pwd

printf "STARTING COLLECTING RESOURCES..."
echo
# cd ..||return ; cd configservice-resources/OUTPUT.DIR||return
aws configservice get-discovered-resource-counts > RESOURCES.json

echo -e "ALL RESOURCES ARE FOUND, CHECK 'RESOURCES.json' AND 'RESOURCES.txt!'"

awk '{$1=$1};/"totalDiscoveredResources":|"resourceType":|"count":/' RESOURCES.json > RESOURCES.txt ;
echo -e
awk '/"totalDiscoveredResources"/' RESOURCES.txt

echo -e "HERE ARE YOUR FILES:"
pwd ; ls ;

sleep 30
kill -9 $PPID

aws configservice get-discovered-resource-counts --"resource-types" "AWS::EC2::Instances"
