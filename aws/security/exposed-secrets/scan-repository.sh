#!/bin/sh

# scan your repo for leaked credentials:
cd ../../../..
pwd
pwd

#REPO: subscription-service

truffleHog --regex --entropy=False subscription-service

# When using the flag –entropy=False and you don't get any output try it without that flag.
# truffleHog --regex --entropy=False subscription-service > trufflehog-results.txt
