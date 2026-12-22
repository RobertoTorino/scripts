#!/bin/bash

echo
DATEANDTIME=$(date)
echo -e "\e[1;96mTHE CURRENT DATE AND TIME IS $DATEANDTIME"
echo ; printf "THE CURRENT WORKING DIRECTORY IS: "; pwd
printf "NOW WE WILL GET ALL LOGGROUPS WITHOUT RETENTION SET..."

for GROUP in `aws --no-paginate --OUTPUT.DIR json logs describe-log-groups | jq --raw-OUTPUT.DIR '.logGroups[] | select (has("retentionInDays") | not).[logGroupName'`
do
echo "$GROUP"
aws --no-paginate --OUTPUT.DIR json logs put-retention-policy --log-group-name "$GROUP" --retention-in-days 30
done
echo -e "\e[0m"


for GROUP in `aws logs describe-log-groups | jq -r '.logGroups[]|select(has("retentionInDays")|not).logGroupName '`
  do
  echo "$GROUP"
aws --OUTPUT.DIR json logs put-retention-policy --log-group-name "$GROUP" --retention-in-days 30
  done


