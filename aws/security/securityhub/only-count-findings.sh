#!/bin/bash
# for debug use: aws "command" --debug

SORTCRITERIA='{ "Field":"SeverityLabel", "SortOrder":"desc" }'

SHCRITICALTOFILE="1-SECURITYHUB-CRITICAL.json"
SHHIGHTOFILE="2-SECURITYHUB-HIGH.json"
SHMEDIUMTOFILE="3-SECURITYHUB-MEDIUM.json"

GETTINGCRITICALINFO="GETTING CRITICAL FINDINGS AND INFO, PLEASE BE PATIENT!"
GETTINGHIGHINFO="GETTING HIGH FINDINGS AND INFO, PLEASE BE PATIENT!"
GETTINGMEDIUMINFO="GETTING MEDIUM FINDINGS AND INFO, PLEASE BE PATIENT!"

SEVERITYLABEL1='"SeverityLabel":[{"Value":"CRITICAL", "Comparison":"EQUALS"'
SEVERITYLABEL2='"SeverityLabel":[{"Value":"HIGH", "Comparison":"EQUALS"'
SEVERITYLABEL3='"SeverityLabel":[{"Value":"MEDIUM", "Comparison":"EQUALS"'

FILTER1='{'$SEVERITYLABEL1'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER2='{'$SEVERITYLABEL2'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER3='{'$SEVERITYLABEL3'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'

printf "NOW WE WILL GET ALL SECURITYHUB FINDINGS AND CALCULATE THE NUMBER OF FINDINGS"

echo -e "$GETTINGCRITICALINFO"
aws securityhub get-findings \
    --filters "$FILTER1" \
    --sort-criteria "$SORTCRITERIA" \
    --max-items 2000 > "$SHCRITICALTOFILE"
echo -e "$GETTINGHIGHINFO"
aws securityhub get-findings \
    --filters "$FILTER2" \
    --sort-criteria "$SORTCRITERIA" \
    --max-items 2000 > "$SHHIGHTOFILE"
echo -e "$GETTINGMEDIUMINFO"
aws securityhub get-findings \
    --filters "$FILTER3" \
    --sort-criteria "$SORTCRITERIA" \
    --max-items 2000 >"$SHMEDIUMTOFILE"
echo
# calculate the number of findings
awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "CRITICAL SECURITYHUB FINDINGS, FIX THEM ASAP!! "}' $SHCRITICALTOFILE
awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "HIGH SECURITYHUB FINDINGS! "}' $SHHIGHTOFILE
awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "MEDIUM SECURITYHUB FINDINGS! "}' $SHMEDIUMTOFILE

echo -en "\007"

sleep 60
kill -9 $PPID
