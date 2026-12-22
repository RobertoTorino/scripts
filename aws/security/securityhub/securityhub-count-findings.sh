#!/bin/sh
# for debug use: aws "command" --debug

SORT='{ "Field":"SeverityLabel", "SORT":"desc" }'

CRITICAL="1-critical.json"
HIGH="1-high.json"
MEDIUM="1-medium.json"

GET_C_INFO="GETTING [  CRITICAL] FINDINGS AND INFO"
GET_H_INFO="GETTING [  HIGH    ] FINDINGS AND INFO"
GET_M_INFO="GETTING [  MEDIUM  ] FINDINGS AND INFO"

SEVERITY1='"SeverityLabel":[{"Value":"CRITICAL", "Comparison":"EQUALS"'
SEVERITY2='"SeverityLabel":[{"Value":"HIGH", "Comparison":"EQUALS"'
SEVERITY3='"SeverityLabel":[{"Value":"MEDIUM", "Comparison":"EQUALS"'

FILTER1='{'$SEVERITY1'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER2='{'$SEVERITY2'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'
FILTER3='{'$SEVERITY3'}], "WorkflowStatus":[{"Value":"NEW", "Comparison":"EQUALS"}], "RecordState":[{"Value":"ACTIVE", "Comparison":"EQUALS"}]}'

aws securityhub get-findings --filters "$FILTER1" --sort-criteria = "$SORT" --max-items 2000 > "$CRITICAL"
aws securityhub get-findings --filters "$FILTER2" --sort-criteria = "$SORT" --max-items 2000 > "$HIGH"
aws securityhub get-findings --filters "$FILTER3" --sort-criteria = "$SORT" --max-items 2000 > "$MEDIUM"
echo

# calculate the number of findings
awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND ", n+0, "CRITICAL FINDINGS "}' $CRITICAL
awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND ", n+0, "HIGH FINDINGS "}' $HIGH
awk 'BEGIN {;} /"Normalized":/ { n++ }; END { print "WE FOUND ", n+0, "MEDIUM FINDINGS "}' $MEDIUM

echo -en "\007"

sleep 60
kill -9 $PPID
