#THE FOLLOWING COMMAND USES aws-costexplorer OUTPUT TO LIST THE SIZE OF A BUCKET AND THE ITEMS STORED WITHIN.
aws s3api list-objects-v2 --bucket cdk-hnb659fds-assets-144590576402-eu-west-1 --output json --query "[sum(Contents[].Size), length(Contents[])]"
