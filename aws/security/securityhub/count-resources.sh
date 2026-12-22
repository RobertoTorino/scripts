#!/bin/bash
# for debug use: aws "command" --debug

echo
DATEANDTIME=$(date)
echo -e "\e[1;106mTHE CURRENT DATE AND TIME IS $DATEANDTIME\e[0m"
echo

SORTCRITERIA='{ "Field":"SeverityLabel", "SortOrder":"desc" }'

SHCRITICALTOFILE="1-SECURITYHUB-CRITICAL.json"
SHHIGHTOFILE="2-SECURITYHUB-HIGH.json"
SHMEDIUMTOFILE="3-SECURITYHUB-MEDIUM.json"

GETTINGCRITICALINFO="\e[1;106mGETTING CRITICAL FINDINGS AND INFO, PLEASE BE PATIENT!\e[0m"
GETTINGHIGHINFO="\e[1;106mGETTING HIGH FINDINGS AND INFO, PLEASE BE PATIENT!\e[0m"
GETTINGMEDIUMINFO="\e[1;106mGETTING MEDIUM FINDINGS AND INFO, PLEASE BE PATIENT!\e[0m"

SEVERITYLABEL1='"SeverityLabel":[{"Value":"CRITICAL", "Comparison":"EQUALS"'
SEVERITYLABEL2='"SeverityLabel":[{"Value":"HIGH", "Comparison":"EQUALS"'
SEVERITYLABEL3='"SeverityLabel":[{"Value":"MEDIUM", "Comparison":"EQUALS"'

FILTER1='{'$SEVERITYLABEL1'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER2='{'$SEVERITYLABEL2'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER3='{'$SEVERITYLABEL3'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'

printf "\e[1;106mTHE CURRENT WORKING DIRECTORY IS: \e[0m"; pwd
echo
cd ..||return
cd scripts-securityhub/output||return

echo -e "$GETTINGCRITICALINFO"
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
    --max-items 1000 > "$SHMEDIUMTOFILE"
sleep 1
echo

# calculate the number of s3 buckets
echo -e BUCKETS:
awk 'BEGIN {;} /Type/ && /AwsS3Bucket/ { n++ }; END { print "WE FOUND ", n+0, "BUCKETS WITH LABEL CRITICAL"}' $SHCRITICALTOFILE
awk 'BEGIN {;} /Type/ && /AwsS3Bucket/ { n++ }; END { print "WE FOUND ", n+0, "BUCKETS WITH LABEL HIGH!"}' $SHHIGHTOFILE
awk 'BEGIN {;} /Type/ && /AwsS3Bucket/ { n++ }; END { print "WE FOUND ", n+0, "BUCKETS WITH LABEL MEDIUM!"}' $SHMEDIUMTOFILE
echo -e SQS-QUEUES:
awk 'BEGIN {;} /Type/ && /AwsSqsQueue/ { n++ }; END { print "WE FOUND ", n+0, "QUEUES WITH LABEL CRITICAL"}' $SHCRITICALTOFILE
awk 'BEGIN {;} /Type/ && /AwsSqsQueue/ { n++ }; END { print "WE FOUND ", n+0, "QUEUES WITH LABEL HIGH!"}' $SHHIGHTOFILE
awk 'BEGIN {;} /Type/ && /AwsSqsQueue/ { n++ }; END { print "WE FOUND ", n+0, "QUEUES WITH LABEL MEDIUM!"}' $SHMEDIUMTOFILE
echo -e SNS-TOPICS:
awk 'BEGIN {;} /Type/ && /AwsSnsTopic/ { n++ }; END { print "WE FOUND ", n+0, "SNSTOPICS WITH LABEL CRITICAL"}' $SHCRITICALTOFILE
awk 'BEGIN {;} /Type/ && /AwsSnsTopic/ { n++ }; END { print "WE FOUND ", n+0, "SNSTOPICS WITH LABEL HIGH!"}' $SHHIGHTOFILE
awk 'BEGIN {;} /Type/ && /AwsSnsTopic/ { n++ }; END { print "WE FOUND ", n+0, "SNSTOPICS WITH LABEL MEDIUM!"}' $SHMEDIUMTOFILE

# s3 findings to file
awk '{$1=$1};/"Title": "S3|"Resources:0[/]Id": "arn:aws:s3/' $SHCRITICALTOFILE > 1-CRITICAL-S3-FINDINGS.txt
awk '{$1=$1};/"Title": "S3|"Resources:0[/]Id": "arn:aws:s3/' $SHHIGHTOFILE > 2-HIGH-S3-FINDINGS.txt
awk '{$1=$1};/"Title": "S3|"Resources:0[/]Id": "arn:aws:s3/' $SHMEDIUMTOFILE > 3-MEDIUM-S3-FINDINGS.txt
#  | sort -u
# sqs findings to file
awk '{$1=$1};/"Title": "SQS|"Resources:0[/]Id": "arn:aws:sqs/' $SHCRITICALTOFILE > 1-CRITICAL-SQS-FINDINGS.txt
awk '{$1=$1};/"Title": "SQS|"Resources:0[/]Id": "arn:aws:sqs/' $SHHIGHTOFILE > 2-HIGH-SQS-FINDINGS.txt
awk '{$1=$1};/"Title": "SQS|"Resources:0[/]Id": "arn:aws:sqs/' $SHMEDIUMTOFILE > 3-MEDIUM-SQS-FINDINGS.txt

# sns findings to file
awk '{$1=$1};/"Title": "SNS|"Resources:0[/]Id": "arn:aws:sns/' $SHCRITICALTOFILE > 1-CRITICAL-SNS-FINDINGS.txt
awk '{$1=$1};/"Title": "SNS|"Resources:0[/]Id": "arn:aws:sns/' $SHHIGHTOFILE > 2-HIGH-SNS-FINDINGS.txt
awk '{$1=$1};/"Title": "SNS|"Resources:0[/]Id": "arn:aws:sns/' $SHMEDIUMTOFILE > 3-MEDIUM-SNS-FINDINGS.txt

# remove duplicates
# awk '!visited[$0]++' 3-HIGH-S3-FINDINGS.txt > S3.txt
# awk '!visited[$0]++' 3-MEDIUM-S3-FINDINGS.txt > S32.txt
# awk '!visited[$0]++' 3-MEDIUM-SQS-FINDINGS.txt > SQS.txt
# awk '!visited[$0]++' 3-MEDIUM-SNS-FINDINGS.txt > SNS.txt
