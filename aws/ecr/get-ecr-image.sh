#!/bin/bash

echo "Log in to ECR"
aws ecr get-login-password --region eu-west-1 | docker login --username AWS --password-stdin 314842100699.dkr.ecr.eu-west-1.amazonaws.com

echo "Pull the docker container"
docker pull 314842100699.dkr.ecr.eu-west-1.amazonaws.com/lvk-nl-persverkopers-repo:latest
