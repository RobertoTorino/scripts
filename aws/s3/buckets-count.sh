#!/usr/bin/env bash
## count your buckets.

aws s3api list-buckets --query "Buckets[].Name" > buckets.txt; sed -i '' 's/[][]//g' buckets.txt; sed -i '' '/^$/d' buckets.txt; awk 'BEGIN {;} ("/[/]/") { n++ }; END { print "FOUND", n+0, "Buckets "}' buckets.txt
