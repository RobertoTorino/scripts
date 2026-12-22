#!/usr/bin/env bash
aws ec2 describe-availability-zones --all-availability-zones

aws ec2 describe-regions \
    --region eu-west-1 \
    --all-regions \
    --query "Regions[].{Name:RegionName}" > AWS_ALL_REGIONS_FOR_ACCOUNT.json

aws ec2 describe-regions --region eu-west-1 --all-regions --query "Regions[].{Name:RegionName}" > AWS_ALL_REGIONS_FOR_ACCOUNT.json



Open Find and Replace dialog. Use shortcut CTRL + SHIFT + R .
^\s*^

It is important to remember that each AWS Region is completely independent.
Any Amazon RDS activity you initiate (for example, creating database instances or listing available database instances)
runs only in your current default AWS Region. The default AWS Region can be changed in the console, by setting the
AWS_DEFAULT_REGION environment variable, or it can be overridden by using the --region parameter with the AWS Command
Line Interface (AWS CLI). For more information, see Configuring the AWS Command Line Interface,
specifically the sections about environment variables and command line options.

Amazon RDS supports special AWS Regions called AWS GovCloud (US) that are designed to allow US government agencies
and customers to move more sensitive workloads into the cloud. The AWS GovCloud (US) Regions address the US governments
specific regulatory and compliance requirements. For more information, see What is AWS GovCloud (US)?

To create or work with an Amazon RDS DB instance in a specific AWS Region, use the corresponding regional service endpoint.

AWS Regions
Each AWS Region is designed to be isolated from the other AWS Regions. This design achieves the greatest possible fault tolerance and stability.
When you view your resources, you see only the resources that are tied to the AWS Region that you specified. This is because AWS Regions are isolated from each other, and we don't automatically replicate resources across AWS Regions.

Region availability
The following table shows the AWS Regions where Amazon RDS is currently available and the endpoint for each Region.

Region Name	Region	Endpoint	Protocol
US East (Ohio)	us-east-2
rds.us-east-2.amazonaws.com
rds-fips.us-east-2.api.aws
rds.us-east-2.api.aws
rds-fips.us-east-2.amazonaws.com
US East (N. Virginia)	us-east-1
rds.us-east-1.amazonaws.com
rds-fips.us-east-1.api.aws
rds-fips.us-east-1.amazonaws.com
rds.us-east-1.api.aws
US West (N. California)	us-west-1
rds.us-west-1.amazonaws.com
rds.us-west-1.api.aws
rds-fips.us-west-1.amazonaws.com
rds-fips.us-west-1.api.aws
US West (Oregon)	us-west-2
rds.us-west-2.amazonaws.com
rds-fips.us-west-2.amazonaws.com
rds.us-west-2.api.aws
rds-fips.us-west-2.api.aws
Africa (Cape Town)	af-south-1
rds.af-south-1.amazonaws.com
rds.af-south-1.api.aws
Asia Pacific (Hong Kong)	ap-east-1
rds.ap-east-1.amazonaws.com
rds.ap-east-1.api.aws
Asia Pacific (Jakarta)	ap-southeast-3	rds.ap-southeast-3.amazonaws.com	HTTPS
Asia Pacific (Mumbai)	ap-south-1
rds.ap-south-1.amazonaws.com
rds.ap-south-1.api.aws
Asia Pacific (Osaka)	ap-northeast-3
rds.ap-northeast-3.amazonaws.com
rds.ap-northeast-3.api.aws
Asia Pacific (Seoul)	ap-northeast-2
rds.ap-northeast-2.amazonaws.com
rds.ap-northeast-2.api.aws
Asia Pacific (Singapore)	ap-southeast-1
rds.ap-southeast-1.amazonaws.com
rds.ap-southeast-1.api.aws
Asia Pacific (Sydney)	ap-southeast-2
rds.ap-southeast-2.amazonaws.com
rds.ap-southeast-2.api.aws
Asia Pacific (Tokyo)	ap-northeast-1
rds.ap-northeast-1.amazonaws.com
rds.ap-northeast-1.api.aws
Canada (Central)	ca-central-1
rds.ca-central-1.amazonaws.com
rds.ca-central-1.api.aws
rds-fips.ca-central-1.api.aws
rds-fips.ca-central-1.amazonaws.com
Europe (Frankfurt)	eu-central-1
rds.eu-central-1.amazonaws.com
rds.eu-central-1.api.aws
Europe (Ireland)	eu-west-1
rds.eu-west-1.amazonaws.com
rds.eu-west-1.api.aws
Europe (London)	eu-west-2
rds.eu-west-2.amazonaws.com
rds.eu-west-2.api.aws
Europe (Milan)	eu-south-1
rds.eu-south-1.amazonaws.com
rds.eu-south-1.api.aws
Europe (Paris)	eu-west-3
rds.eu-west-3.amazonaws.com
rds.eu-west-3.api.aws
Europe (Stockholm)	eu-north-1
rds.eu-north-1.amazonaws.com
rds.eu-north-1.api.aws
Middle East (Bahrain)	me-south-1
rds.me-south-1.amazonaws.com
rds.me-south-1.api.aws
South America (São Paulo)	sa-east-1
rds.sa-east-1.amazonaws.com
rds.sa-east-1.api.aws
AWS GovCloud (US-East)	us-gov-east-1	rds.us-gov-east-1.amazonaws.com	HTTPS
AWS GovCloud (US-West)	us-gov-west-1	rds.us-gov-west-1.amazonaws.com	HTTPS



All names
US East (Ohio)	us-east-2
US East (N. Virginia)	us-east-1
US West (N. California)	us-west-1
US West (Oregon)	us-west-2
Africa (Cape Town)	af-south-1
Asia Pacific (Hong Kong)	ap-east-1
Asia Pacific (Jakarta)	ap-southeast-3
Asia Pacific (Mumbai)	ap-south-1
Asia Pacific (Osaka)	ap-northeast-3
Asia Pacific (Seoul)	ap-northeast-2
Asia Pacific (Singapore)	ap-southeast-1
Asia Pacific (Sydney)	ap-southeast-2
Asia Pacific (Tokyo)	ap-northeast-1
Canada (Central)	ca-central-1
Europe (Frankfurt)	eu-central-1
Europe (Ireland)	eu-west-1
Europe (London)	eu-west-2
Europe (Milan)	eu-south-1
Europe (Paris)	eu-west-3
Europe (Stockholm)	eu-north-1
Middle East (Bahrain)	me-south-1
South America (Sao Paulo)	sa-east-1
AWS GovCloud (US-East)	us-gov-east-1
AWS GovCloud (US-West)	us-gov-west-1
