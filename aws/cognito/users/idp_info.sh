#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE


aws cognito-idp describe-identity-provider --user-pool-id "" --provider-name ""
