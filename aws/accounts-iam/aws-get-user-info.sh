#!/bin/sh

{ aws sts get-caller-identity & aws iam list-account-aliases; } | jq -s ".|add"


