#!/bin/bash

aws s3api put-bucket-encryption --bucket elasticbeanstalk-us-east-1-978605098368 --server-side-encryption-configuration '
	"Rules": [{
		"ApplyServerSideEncryptionByDefault": {
			"SSEAlgorithm": "AES256"
		}
	}]
}'
