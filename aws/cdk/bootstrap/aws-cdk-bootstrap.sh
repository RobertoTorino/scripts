#!/bin/sh

# get bootstrap template from aws
cdk bootstrap --show-template > ~/Ideaprojects/__app-scripts/_output.dir/bootstrap-template.yaml

aws ssm get-parameters --name '/cdk-bootstrap/hnb659fds/version' --query 'Parameters[0].Value'| jq '.|fromjson'

# /Users/wolf003/IdeaProjects/__app-_scripts/_output.dir
# cdk bootstrap aws://978605098368/eu-west-1
# cdk bootstrap 978605098368/eu-west-1 978605098368/eu-central-1
