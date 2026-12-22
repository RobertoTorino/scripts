aws s3api list-buckets --query "Buckets[].Name" > list-buckets.txt
aws s3api list-buckets --query Owner.ID --output text
