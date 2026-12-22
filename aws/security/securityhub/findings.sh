#!/bin/bash
# for debug use: aws "command" --debug

echo
DATEANDTIME=$(date)
echo -e "\e[1;106mTHE CURRENT DATE AND TIME IS $DATEANDTIME\e[0m"
echo

SORTCRITERIA='{ "Field":"SeverityLabel", "SortOrder":"desc" }'

SHCRITICALTOFILE="1-securityhub-critical.json"
SHHIGHTOFILE="2-securityhub-high.json"
SHMEDIUMTOFILE="3-securityhub-medium.json"

GETTINGCRITICALINFO="\e[1;106mGETTING CRITICAL FINDINGS AND INFO, PLEASE BE PATIENT!\e[0m"
GETTINGHIGHINFO="\e[1;106mGETTING HIGH FINDINGS AND INFO, PLEASE BE PATIENT!\e[0m"
GETTINGMEDIUMINFO="\e[1;106mGETTING MEDIUM FINDINGS AND INFO, PLEASE BE PATIENT!\e[0m"

AWKCRITICALTOFILE="1-critical-findings-info.txt"
AWKHIGHTOFILE="2-high-findings-info.txt"
AWKMEDIUMTOFILE="3-medium-findings-info.txt"

SEVERITYLABEL1='"SeverityLabel":[{"Value":"CRITICAL", "Comparison":"EQUALS"'
SEVERITYLABEL2='"SeverityLabel":[{"Value":"HIGH", "Comparison":"EQUALS"'
SEVERITYLABEL3='"SeverityLabel":[{"Value":"MEDIUM", "Comparison":"EQUALS"'

FILTER1='{'$SEVERITYLABEL1'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER2='{'$SEVERITYLABEL2'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER3='{'$SEVERITYLABEL3'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'

printf "\e[1;106mNOW WE WILL GET ALL SECURITYHUB FINDINGS, CALCULATE THE NUMBER OF FINDINGS AND PUSH THEM TO AN S3 BUCKET\e[0m"

echo -e "\e[0m"
cd ..||return
cd scripts-securityhub/output||return

echo -e "$GETTINGCRITICALINFO\e[0m"
aws securityhub get-findings \
    --filters "$FILTER1" \
    --sort-criteria "$SORTCRITERIA" \
    --max-items 1000 > "$SHCRITICALTOFILE"
echo -e "$GETTINGHIGHINFO"
aws securityhub get-findings \
    --filters "$FILTER2" \
    --sort-criteria "$SORTCRITERIA" \
    --max-items 1000 > "$SHHIGHTOFILE"
echo -e "$GETTINGMEDIUMINFO"
aws securityhub get-findings \
    --filters "$FILTER3" \
    --sort-criteria "$SORTCRITERIA" \
    --max-items 1000 >"$SHMEDIUMTOFILE"
sleep 1
echo
# calculate the number of findings
awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "CRITICAL SECURITYHUB FINDINGS, FIX THEM ASAP!! "}' $SHCRITICALTOFILE
awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "HIGH SECURITYHUB FINDINGS! "}' $SHHIGHTOFILE
awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "MEDIUM SECURITYHUB FINDINGS! "}' $SHMEDIUMTOFILE
echo
# calculate the number of s3 buckets
awk 'BEGIN {;} /Type/ && /AwsS3Bucket/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "S3 BUCKETS WITH LABEL CRITICAL, FIX THEM ASAP!! "}' $SHCRITICALTOFILE
awk 'BEGIN {;} /Type/ && /AwsS3Bucket/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "S3 BUCKETS WITH LABEL HIGH!"}' $SHHIGHTOFILE
awk 'BEGIN {;} /Type/ && /AwsS3Bucket/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "S3 BUCKETS WITH LABEL MEDIUM!"}' $SHMEDIUMTOFILE
echo
# s3 findings to file
awk '{$1=$1};/"Title": "S3|"Resources:0[/]Id": "arn:aws:s3/' $SHMEDIUMTOFILE > 3-medium-s3-findings.txt

# findings info to file
awk '{$1=$1};/Resources:0[/]Id|Title|Description/' $SHCRITICALTOFILE > "$AWKCRITICALTOFILE"
echo -e "\e[1;106mAWK WROTE SECURITYHUB FINDINGS INFO TO: \e[91m$AWKCRITICALTOFILE\e[0m"
awk '{$1=$1};/Resources:0[/]Id|Title|Description/' $SHHIGHTOFILE > "$AWKHIGHTOFILE"
echo -e "\e[1;106mAWK WROTE SECURITYHUB FINDINGS INFO TO: \e[91m$AWKHIGHTOFILE\e[0m"
awk '{$1=$1};/Resources:0[/]Id|Title|Description/' $SHMEDIUMTOFILE > "$AWKMEDIUMTOFILE"
echo -e "\e[1;106mAWK WROTE SECURITYHUB FINDINGS INFO TO: \e[91m$AWKMEDIUMTOFILE\e[0m"
echo


printf "\e[1;106mYOU CAN FIND YOUR FILES IN THIS DIRECTORY: \e[1;91m" ; pwd
echo -e "\e[0m"
ls

#aws s3 cp sh-findings/"$SHCRITICALTOFILE" s3://oplage-infrastructure/"$(date +"%F_%T")"_"$SHCRITICALTOFILE"
#aws s3 cp sh-findings/"$SHHIGHTOFILE" s3://oplage-infrastructure/"$(date +"%F_%T")"_"$SHHIGHTOFILE"
#aws s3 cp sh-findings/"$SHMEDIUMTOFILE" s3://oplage-infrastructure/"$(date +"%F_%T")"_"$SHMEDIUMTOFILE"

#ToDo check if connection is up / print Title GroupName and GroupId create s3 bucket with policies schedule job to run push to slack

#exit script after 1 minute
#sleep 60
#kill -9 $PPID
