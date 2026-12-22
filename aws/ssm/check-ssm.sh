aws ssm send-command \
--instance-ids i-070ae0e5a6e792657 \
--document-name AWS-RefreshAssociation \
--targets Key=instanceids,Values=i-070ae0e5a6e792657

aws ssm send-command \
--document-name "AWS-UpdateSSMAgent" \
--document-version "1" \
--targets '[{"Key":"InstanceIds","Values":["i-070ae0e5a6e792657"]}]' \
--parameters '{"version":[""],"allowDowngrade":["false"]}' \
--timeout-seconds 600 \
--max-concurrency "50" \
--max-errors "0" \
--region eu-west-1
