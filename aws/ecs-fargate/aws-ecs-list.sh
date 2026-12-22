aws ssm describe-instance-information \
--query 'InstanceInformationList[*].[InstanceId,PlatformType,PlatformName,IPAddress]' \
--output table --region eu-west-1


