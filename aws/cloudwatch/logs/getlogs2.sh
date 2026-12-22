loop through the groups and streams and get the last 10 messages since midnight:
for group in $logs; do for stream in $(aws logs describe-log-streams --log-group-name $group --order-by LastEventTime --descending --max-items 1 | jq -r '[
# .logStreams[0].logStreamName + " "] | add'); do echo ">>>"; echo GROUP: $group; echo STREAM: $stream; \
aws logs get-log-events --limit 10 --log-group-name
$group --log-stream-name $stream --start-time $(date -d '2022-02-25T00:00:00.000Z' | cut -b1-13) | jq -r ".events[].message"; done; done

2022-01-30T14:31:49.997000+00:00

2022-02-25T00:00:00.000Z
aws logs get-log-events --limit 10 --log-group-name "2022/01/19/[$LATEST]0d45b09843094a8992c7d342b1534464"
