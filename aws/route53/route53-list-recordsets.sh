#!/usr/bin/env bash

aws route53 list-resource-record-sets --hosted-zone-id 'Z031673934MKO7CCOAYTL' | jq -r '.ResourceRecordSets[]| select (.TTL >= 300)'  > route53-recordset.json