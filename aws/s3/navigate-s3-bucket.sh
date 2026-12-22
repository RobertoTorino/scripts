#!/bin/sh

# List All Objects in the Bucket:
aws s3 ls s3://<bucket-name>/

# Navigate into a "Folder":
aws s3 ls s3://<bucket-name>/<folder-name>/

# List all objects, including all subfolders:
aws s3 ls s3://<bucket-name>/ --recursive

# Use the --query option to filter objects by a prefix:
aws s3api list-objects-v2 --bucket <bucket-name> --prefix "<folder-name>/"

# View the Folder Hierarchy with Common Prefixes:
aws s3api list-objects-v2 --bucket <bucket-name> --delimiter "/"
