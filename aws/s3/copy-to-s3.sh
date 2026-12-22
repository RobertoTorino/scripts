# prod-csa-lvk-be-ora-rds-lvkbegenericbucket4acd9f-1xk79ufqm1zdj

#aws s3 sync MYFOLDER/ s3://your-s3-bucket/downloads/MYFOLDER/
#aws s3 sync S3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/CEST-68/ s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1bu37m9awnphf/CEST-68/
#aws s3 sync S3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/frmsal.jar s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1bu37m9awnphf/frmsal.jar
#aws s3-copy S3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/frmsal.jar s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1bu37m9awnphf/frmsal.jar
#aws s3 cp s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/frmsal.jar/MYFOLDER/ s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1bu37m9awnphf/frmsal.jar --recursive

# connectionString:
# '(DESCRIPTION=(ADDRESS=(PROTOCOL=TCP)(HOST=BE-PROD.LVK.DPGMEDIA.CLOUD)(PORT=1521))(CONNECT_DATA=(SERVICE_NAME=LVKBEP)))" >>/usr/lib/oracle/19.10/client64/tnsnames.ora;',

#check system
#uname -a
#
#grep -ni 'error\|failure' $(sudo find /var/log -name cfn\* -or -name cloud-init\*)
#
#[root@ip-10-228-193-198 home]# kill -l
#
#ps aux | grep httpd
#ps aux | grep apache2
#ps aux | grep  firefox
#
#jdbc:oracle:thin:@//nowxni2u7hm7el.cgrfqrbjeyjm.eu-west-1.rds.amazonaws.com:1521/LVKBENP
#jdbc:oracle:thin:@//nowxni2u7hm7el.cgrfqrbjeyjm.eu-west-1.rds.amazonaws.com:1521/LVKBENP

