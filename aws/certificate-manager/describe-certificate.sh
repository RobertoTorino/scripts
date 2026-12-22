#!/bin/bash

# Describe the certificate
CERTIFICATE_ARN=arn:aws:acm:eu-west-1:314842100699:certificate/ad919a70-a18f-4f53-a6b9-8c99ac79320d

aws acm describe-certificate --certificate-arn $CERTIFICATE_ARN > certificate.json
