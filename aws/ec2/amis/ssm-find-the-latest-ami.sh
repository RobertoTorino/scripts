#!/usr/bin/env bash

#FIND THE LATEST AMAZON LINUX AMI USING SYSTEMS MANAGER

#Amazon EC2 provides AWS Systems Manager public parameters for AWS-maintained public AMIs that you can use when launching instances.
#For example, the EC2-provided parameter
#/aws/service/ami-amazon-linux-latest/amzn2-ami-hvm-x86_64-gp2
#is available in all Regions and always points to the latest version of the Amazon Linux 2 AMI in a given Region.

#YOU CAN VIEW A LIST OF ALL LINUX AMIS IN THE CURRENT AWS REGION BY USING THE FOLLOWING COMMAND IN THE AWS CLI.

aws ssm get-parameters-by-path --path /aws/service/ami-amazon-linux-latest --query "Parameters[].Name"
aws ssm get-parameters-by-path --path /aws/service/ami-amazon-linux-latest/amzn2-ami-hvm-x86_64-gp2
    {
        "Name": "/aws/service/ami-amazon-linux-latest/amzn2-ami-minimal-hvm-x86_64-ebs",
        "Type": "String",
        "Value": "ami-07a950ca951f21ce3",
        "Version": 52,
        "LastModifiedDate": 1633564232.672,
        "ARN": "arn:aws:ssm:eu-west-1::parameter/aws/service/ami-amazon-linux-latest/amzn2-ami-minimal-hvm-x86_64-gp2",
        "DataType": "text"
    }

 Type: AWS::SSM::Parameter::Value<AWS::EC2::Image::Id>
    Description: "Specifies the AMI to be used for container instances."
    Default: /aws/service/ami-amazon-linux-latest/amzn2-ami-hvm-x86_64-gp2

aws ssm get-parameters-by-path --path %PATH% --no-paginate --region %REGION% --query "Parameters[].{Key:Name,Val:Value}" --output json
aws ssm get-parameters-by-path --path /aws/service/ami-amazon-linux-latest --no-paginate --region eu-west-1 --query "Parameters[].{Key:Name,Val:Value}"
aws ssm get-parameters-by-path --path /aws/service/ami-amazon-linux-latest --no-paginate --region eu-west-1 \
--query "Parameters[].{Key:Name,Val:Value,Version:Version,ARN:ARN,}"

/aws/service/ami-amazon-linux-latest

#LATEST WINDOWS AMI
aws ec2 describe-images --region "eu-west-1" --owners amazon --filters "Name=name,Values=Windows_Server*" --query 'sort_by(Images, &CreationDate)[].Name'

amazon/Windows_Server-2019-English-Full-Base-2021.09.15

-latest --query "Parameters[].Name"

getent hosts  asdsabfjasga.api.oplage.persgroep.cloud

add iam role to instance with permissions
ssh 22 192.168.200.0/21 for security group

install latest aws cli
pip3 install --upgrade --user awscli

install python
sudo yum list | grep python3
sudo yum install python3

ec2 set python back to python2 to get yum to work again
sudo ln -sfn /usr/bin/python2 /usr/bin/python

aws sts get-caller-identity
sudo yum info amazon-ssm-agent
aws ssm send-command --document-name "AWS-UpdateSSMAgent" --document-version "1" --targets '[{"Key":"InstanceIds","Values":["i-0b00a31455fde4d33"]}]' --parameters '{"version":[""],"allowDowngrade":["false"]}' --timeout-seconds 600 --max-concurrency "50" --max-errors "0" --region eu-west-1

pip3 install ec2instanceconnectcli
mssh i-0b00a31455fde4d33

DISABLE IMDSV2
aws ec2 modify-instance-metadata-options --instance-id i-0883205f04c682361 --http-endpoint enabled --http-token optional

ENABLE IMDSV2
aws ec2 modify-instance-metadata-options --instance-id i-0883205f04c682361 --http-endpoint enabled --http-tokens required

CHECK
aws ec2 describe-instances --instance-id i-024725a1d7bee72c9

aws ssm send-command --document-name "AWS-UpdateSSMAgent" --document-version "1" --targets '[{"Key":"InstanceIds","Values":["i-024725a1d7bee72c9"]}]' --parameters '{"version":[""],"allowDowngrade":["false"]}' --timeout-seconds 600 --max-concurrency "50" --max-errors "0" --region eu-west-1

