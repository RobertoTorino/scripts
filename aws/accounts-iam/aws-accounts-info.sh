#!/bin/sh

aws sts get-caller-identity --query Account --output text && aws iam list-account-aliases --query AccountAliases --output text
