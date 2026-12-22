#!/bin/bash

function logRetention() {

  AWS="aws --output json"
  JQ="jq --raw-output"

  # shellcheck disable=SC2006
  for GROUP in $($AWS logs describe-log-groups | $JQ -r '.logGroups[] | select (has("retentionInDays") | not).logGroupName' >logs.txt); do
    echo "$GROUP"
    $AWS logs put-retention-policy --log-group-name "$GROUP" --retention-in-days 30

    sleep 2
  done

  echo -ne
  awk 'BEGIN {;} /[/]/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "LOGGROUPS WITHOUT RETENTION SET! "}' logs.txt
  echo -e
  sleep 2

  echo -ne
  echo -e SETTING RETENTION NOW!
  sleep 1 |
    for GROUP in $($AWS logs describe-log-groups | $JQ -r '.logGroups[] | select (has("retentionInDays") | not).logGroupName' >logs.txt); do
      echo "$GROUP"
      echo -ne
      awk 'BEGIN {;} /[/]/ { n++ }; END { print "WE FOUND A TOTAL OF ", n+0, "LOGGROUPS WITHOUT RETENTION SET! "}' logs.txt
      echo -e
      sleep 1
    done
  sleep 2
}
