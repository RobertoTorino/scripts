#!/bin/sh

ID=$( aws sts get-caller-identity --query Account --output text )
ALIAS=$( aws iam list-account-aliases --query AccountAliases --output text )
echo
echo "\033[1;31m*** $ID - $ALIAS *** \033[0m"

aws elbv2 describe-load-balancers \
	--region us-east-1 \
	--query 'LoadBalancers[?(Type == `application`)].LoadBalancerArn | []'


aws elbv2 describe-load-balancer-attributes
	--region us-east-1
	--load-balancer-arn arn:aws:elasticloadbalancing:us-east-1:123456789012:loadbalancer/app/cc-web-alb/aaaabbbbccccdddd
	--query 'Attributes[?(Key == `access_logs._s3.enabled`)].Value | []'

