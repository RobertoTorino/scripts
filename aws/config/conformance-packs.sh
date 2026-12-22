#!/bin/sh
alias assume="source assume"

# Set your aws profile in the terminal
assume DISTRIBUTIE-769369456184

echo "Set your aws profile in the terminal window where the script is running."
# Date in this format [2024-08-07-11:21:15].
DATE=$(date +%Y-%m-%d-%H:%M:%S)

# Check AWS id and alias
ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo "*** $ID - $ALIAS ***"

echo "dpg-security-202409-cf conformance pack"
aws configservice describe-conformance-pack-compliance \
--conformance-pack-name="dpg-security-202409-cf" > dpg-security-202409-cf-distributie-"$DATE".json

echo "dpg-security-202501-cf conformance pack"
aws configservice describe-conformance-pack-compliance \
--conformance-pack-name="dpg-security-202501-cf" > dpg-security-202501-cf-distributie-"$DATE".json


