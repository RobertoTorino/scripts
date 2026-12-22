
#Copy to S3
#from local or ec2 to bucket
aws s3 cp awscliv2.zip s3://non-prod-csa-lvk-be-linu-lvkbelinuxscriptsbuckete-ylozxsrdsqwy/aws/awscliv2.zip/
aws s3 cp awscliv2.zip s3://prod-csa-lvk-be-linux-sc-lvkbelinuxscriptsbuckete-wtt4okxcxjuv/aws/awscliv2.zip/

#from bucket to bucket
aws s3 cp s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/appl/ s3://non-prod-csa-lvk-be-linu-lvkbelinuxscriptsbuckete-ylozxsrdsqwy/appl/ --recursive
aws s3 cp s3://non-prod-csa-lvk-be-linu-lvkbelinuxscriptsbuckete-ylozxsrdsqwy/appl/ s3://prod-csa-lvk-be-linux-sc-lvkbelinuxscriptsbuckete-wtt4okxcxjuv/appl/ --recursive

aws s3 sync s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/cwallet.sso/ s3://prod-csa-lvk-be-ora-rds-lvkbegenericbucket4acd9f-1xk79ufqm1zdj/cwallet.sso/ --recursive

aws s3 cp awscliv2.zip s3://prod-csa-lvk-be-linux-sc-lvkbelinuxscriptsbuckete-wtt4okxcxjuv/awscli/awscliv2.zip/
aws s3 sync s3://remote_S3_bucket local_directory

Copy-S3Object --BucketName s3://prod-csa-lvk-be-ora-rds-lvkbegenericbucket4acd9f-1xk79ufqm1zdj --KeyPrefix prod-csa-lvk-be-ora-rds-lvkbegenericbucket4acd9f-1xk79ufqm1zdj/CEST-68/ --LocalFolder C:\OracleInstall

aws s3 sync s3://prod-csa-lvk-be-ora-rds-lvkbegenericbucket4acd9f-1xk79ufqm1zdj/CEST-68/  C:\OracleInstall
