#!/usr/bin/env bash

#LIST THE URLS OF ALL SQS QUEUES AVAILABLE IN THE SELECTED AWS REGION
aws sqs list-queues \
	--region eu-west-1 > queues-urls.txt
