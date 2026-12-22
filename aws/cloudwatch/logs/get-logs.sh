start="2018-03-30T10:00:00+0900"
end="2018-03-30T11:00:00+0900"
start-time=$(expr `date -j -f %FT%T%z ${start} +%s` \* 1000)
end-time=$(expr `date -j -f %FT%T%z ${end} +%s` \* 1000)
aws logs get-log-events --log-group-name LogGroupName --log-stream-name LogStreamName --start-time ${start-time} --end-time ${end-time} --query 'events[]'
 --output text | awk '{ $1 = ""; print }'
