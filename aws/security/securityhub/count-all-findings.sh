#!/bin/bash
# for debug use: aws "command" --debug
#echo
#DATEANDTIME=$(date)
#echo -e "THE CURRENT DATE AND TIME IS $DATEANDTIME"
#echo

SORTCRITERIA='{ "Field":"SeverityLabel", "SortOrder":"desc" }'

SHCRITICALTOFILE="1-securityhub-critical.json"
SHHIGHTOFILE="2-securityhub-high.json"
SHMEDIUMTOFILE="3-securityhub-medium.json"

GETTINGCRITICALINFO="GETTING ALL RESOURCES WITH CRITICAL FINDINGS, PLEASE BE PATIENT!"
GETTINGHIGHINFO="GETTING ALL RESOURCES WITH HIGH FINDINGS, PLEASE BE PATIENT"
GETTINGMEDIUMINFO="GETTING ALL RESOURCES WITH MEDIUM FINDINGS, PLEASE BE PATIENT!"

SEVERITYLABEL1='"SeverityLabel":[{"Value":"CRITICAL", "Comparison":"EQUALS"'
SEVERITYLABEL2='"SeverityLabel":[{"Value":"HIGH", "Comparison":"EQUALS"'
SEVERITYLABEL3='"SeverityLabel":[{"Value":"MEDIUM", "Comparison":"EQUALS"'

FILTER1='{'$SEVERITYLABEL1'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER2='{'$SEVERITYLABEL2'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER3='{'$SEVERITYLABEL3'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'

printf "\e[1;106mNOW WE WILL GET ALL SECURITY HUB FINDINGS AND CALCULATE THE NUMBER OF FINDINGS\e[0m"
echo
cd ..||return
#cd scripts-securityhub/output||return
echo
echo -e "$GETTINGCRITICALINFO"
aws securityhub get-findings \
    --filters "$FILTER1" \
    --sort-criteria "$SORTCRITERIA" \
    --max-items 1000 > "$SHCRITICALTOFILE"
echo -e "$GETTINGHIGHINFO"
#aws securityhub get-findings \
#    --filters "$FILTER2" \
#    --sort-criteria "$SORTCRITERIA" \
#    --max-items 1000 > "$SHHIGHTOFILE"
echo -e "$GETTINGMEDIUMINFO"
#aws securityhub get-findings \
#    --filters "$FILTER3" \
#    --sort-criteria "$SORTCRITERIA" \
#    --max-items 1000 > "$SHMEDIUMTOFILE"

# calculate the number of findings
echo
#awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "CRITICAL FINDINGS!"}' $SHCRITICALTOFILE
#awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "HIGH FINDINGS! "}' $SHHIGHTOFILE
#awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "MEDIUM FINDINGS! "}' $SHMEDIUMTOFILE
echo

# calculate the number of resources
#printf "\e[1;106mGETTING ALL BUCKET FINDINGS, PLEASE BE PATIENT!\e[0m"
#echo
#sleep 1
#echo -ne
#awk 'BEGIN {;} /Type/ && /AwsS3Bucket/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "BUCKETS WITH LABEL CRITICAL, FIX THEM ASAP!! "}' $SHCRITICALTOFILE
#awk 'BEGIN {;} /Type/ && /AwsS3Bucket/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "BUCKETS WITH LABEL HIGH!"}' $SHHIGHTOFILE
#awk 'BEGIN {;} /Type/ && /AwsS3Bucket/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "BUCKETS WITH LABEL MEDIUM!"}' $SHMEDIUMTOFILE
#echo -e

#printf "\e[1;106mGETTING ALL SECRETSMANAGERSECRETS FINDINGS, PLEASE BE PATIENT!\e[0m"
#echo
#sleep 1
#echo -ne
#awk 'BEGIN {;} /Type/ && /AwsSecretsManagerSecret/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "SECRETSMANAGERSECRETS WITH LABEL CRITICAL, FIX THEM ASAP!! "}' $SHCRITICALTOFILE
#awk 'BEGIN {;} /Type/ && /AwsSecretsManagerSecret/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "SECRETSMANAGERSECRETS WITH LABEL HIGH!"}' $SHHIGHTOFILE
#awk 'BEGIN {;} /Type/ && /AwsSecretsManagerSecret/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "SECRETSMANAGERSECRETS WITH LABEL MEDIUM!"}' $SHMEDIUMTOFILE
#echo -e

#printf "\e[1;106mGETTING ALL SQSQUEUES FINDINGS, PLEASE BE PATIENT!\e[0m"
#echo
#sleep 1
#echo -ne
#awk 'BEGIN {;} /Type/ && /AwsSqsQueue/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "SQSQUEUES WITH LABEL CRITICAL, FIX THEM ASAP!! "}' $SHCRITICALTOFILE
#awk 'BEGIN {;} /Type/ && /AwsSqsQueue/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "SQSQUEUES WITH LABEL HIGH!"}' $SHHIGHTOFILE
#awk 'BEGIN {;} /Type/ && /AwsSqsQueue/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "SQSQUEUES WITH LABEL MEDIUM!"}' $SHMEDIUMTOFILE
#echo -e
#echo -en "\007"
#echo -e
