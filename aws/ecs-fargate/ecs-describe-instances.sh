aws ec2 describe-instances \
    --instance-ids i-0978cc370e81d72ae \
    --output json


aws ssm describe-instance-information \
	--instance-information-filter-list key=InstanceIds,valueSet=i-0978cc370e81d72ae \
	--query "InstanceInformationList"

	aws ssm describe-instance-information \
  --query 'InstanceInformationList[*].[InstanceId,PlatformType,PlatformName,IPAddress]' \
  --output table --region eu-west-1


aws ec2 describe-instances --instance-id i-0978cc370e81d72ae

