#aws ssm describe-instance-information --query 'InstanceInformationList[*].[InstanceId,Reservations,State,PlatformType,PlatformName]' > test.json
aws aws ssm describe-instance-information --query | jq '[.Reservations | .[] | .Instances | .[] | {InstanceId: .InstanceId, State: .State, PlatformType: .PlatformType, PlatformName: .PlatformName}]'
