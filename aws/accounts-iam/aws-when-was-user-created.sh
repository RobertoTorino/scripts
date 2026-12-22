#!/bin/sh

aws iam get-user | jq -r ".User.CreateDate[:4]"
