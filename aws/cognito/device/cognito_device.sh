#!/bin/sh

# COMMENT OUT WHAT YOU WANT TO HAVE!!
alias assume="source assume"
PROFILE="DISTRIBUTIE-769369456184"
assume $PROFILE


aws cognito-idp initiate-auth \
  --region eu-west-1 \
  --client-id h8c3lsmj5b2pddvfbke2io14h \
  --auth-flow USER_PASSWORD_AUTH \
  --auth-parameters USERNAME=username,PASSWORD=password \
  --user-context-data EncodedData=mycontextdata \
  --client-metadata MyTestKey=MyTestValue
