aws ec2 describe-instances \
	--filters "Name=instance-state-name,Values=running"


aws ssm describe-instance-information
	--instance-information-filter-list key=InstanceIds,valueSet=i-0df623448baf4f9e4  \
	--query "InstanceInformationList"
