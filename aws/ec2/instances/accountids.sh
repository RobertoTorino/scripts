aws ec2 describe-instances \
| jq '[.Reservations | .[] | .Instances | .[] | {InstanceId: .InstanceId, State: .State}]' > omnichannel-791385305479.json

