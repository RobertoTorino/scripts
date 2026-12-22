#!/bin/bash

aws s3api copy-object --copy-source \
--key lvk-poc-oracle-binaries/cwallet.sso \
--bucket non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/lvk-poc-oracle-binaries/cwallet.sso \
--acl bucket-owner-full-control --debug

#aws s3api copy-object
# --copy-source
# --key paper-delivery-service-edition-delivery-non-prod/PZSD_2021-12-04_2021-12-02-10-56-50.jsonl
# --bucket distribution-ftp-bucket-qa/2021-12-04_PZSD.jsonl
# --acl bucket-owner-full-control

# aws s3api get-object-acl --bucket lvk-poc-oracle-binaries --key cwallet.sso > file_owner.json

aws s3 cp s3://lvk-poc-oracle-binaries/ s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/ --recursive --debug
aws s3 cp s3://dpp-lvk-poc-non-prod/ s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/ --recursive --debug

# To copy the files from EC2 to S3
aws s3 cp cgicmd.dat s3://lvk-poc-oracle-binaries/oracle/
aws s3 cp p21769913_204201020_MSWIN-x86-64.zip s3://lvk-poc-oracle-binaries/oracle/
aws s3 cp sqldeveloper-21.2.1.204.1703-no-jre.zip s3://lvk-poc-oracle-binaries/oracle/
aws s3 cp V1010481-01.zip s3://lvk-poc-oracle-binaries/oracle/
aws s3 cp V983368-01.zip s3://lvk-poc-oracle-binaries/oracle/
aws s3 cp V983393-01.zip s3://lvk-poc-oracle-binaries/oracle/
----                -------------         ------ ----
-a----       10/18/2021   9:40 AM           4441 cgicmd.dat
-a----       12/30/2021   8:40 AM       22006230 p21769913_204201020_MSWIN-x86-64.zip
-a----       10/21/2021   9:42 AM      458220863 sqldeveloper-21.2.1.204.1703-no-jre.zip
-a----       10/14/2021   7:28 AM      175510880 V1010481-01.zip
-a----       10/14/2021   7:28 AM     1635717400 V983368-01.zip
-a----       10/14/2021   7:32 AM     2425937390 V983393-01.zip

aws s3 cp s3://lvk-poc-oracle-binaries/oracle/ s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/oracle --recursive

    Directory: C:\users\User01\Downloads
Mode                LastWriteTime         Length Name
----                -------------         ------ ----
d-----        8/23/2021   1:40 AM                6880880
d-----       10/29/2021   7:22 AM                Caffo9203
d-----        7/20/2021  12:43 PM                WLS_SPB_12.2.1.4.210716
-a----       10/14/2021   7:36 AM        1447178 7z1900-x64.exe
-a----       10/29/2021   7:15 AM       50149170 Caffo9203.zip
------        9/13/2019   8:02 AM     1636007590 fmw_12.2.1.4.0_infrastructure.jar
------        9/16/2019   4:18 PM          10185 fmw_12214_readme.html
-a----       10/21/2021   7:47 AM         240820 frmsal.jar
-a----       11/23/2021   7:55 AM       11127083 hs_err_pid10680.mdmp
-a----       11/23/2021   7:54 AM          25809 hs_err_pid4116.log
------        6/30/2021   8:30 AM      177687872 jdk-8u301-windows-x64.exe
-a----       10/18/2021  11:49 AM        4346312 npp.8.1.7.Installer.x64.exe
-a----       10/18/2021   8:14 AM           6392 oraclehome1.reg
-a----       10/11/2021   6:38 PM       52172002 p28186730_139427_Generic.zip
-a----       10/14/2021   7:58 AM      487283542 p33125241_122140_Generic.zip
-a----       10/14/2021  12:07 PM           3988 rcuResponseFile.properties
-a----       11/23/2021   7:54 AM         207905 replay_pid4116.log
-a----        12/2/2021  10:54 AM          74509 rwservlet
------        9/14/2019   1:39 AM     2436302241 setup_fmw_12.2.1.4.0_fr_win64.exe
-a----       10/14/2021   9:00 AM        5677032 vcredist_x64-2010.exe
-a----       10/14/2021   9:00 AM        7186992 vcredist_x64-2012.exe
-a----       10/14/2021   9:00 AM        7200744 vcredist_x64-2013.exe
-a----       10/14/2021   8:58 AM       25170720 VC_redist.x64-2015+.exe

aws s3 cp 7z1900-x64.exe s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp Caffo9203.zip s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp fmw_12.2.1.4.0_infrastructure.jar s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp fmw_12214_readme.html s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp frmsal.jar s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp hs_err_pid10680.mdmp s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp hs_err_pid4116.log s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp jdk-8u301-windows-x64.exe s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp npp.8.1.7.Installer.x64.exe s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp p28186730_139427_Generic.zip s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp p33125241_122140_Generic.zip s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp rcuResponseFile.properties s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp replay_pid4116.log s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp rwservlet s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp setup_fmw_12.2.1.4.0_fr_win64.exe s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp vcredist_x64-2010.exe s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp vcredist_x64-2013.exe s3://lvk-poc-oracle-binaries/oracle/downloads/
aws s3 cp VC_redist.x64-2015+.exe s3://lvk-poc-oracle-binaries/oracle/downloads/

aws s3 cp s3://lvk-poc-oracle-binaries/oracle/downloads/ s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/oracle/downloads/ --recursive

    Directory: C:\users\User01\Downloads\6880880
Mode                LastWriteTime         Length Name
----                -------------         ------ ----
------        8/23/2021   1:40 AM       52316399 opatch_generic.jar
------         9/9/2021   4:17 PM          12923 README.txt
------        8/23/2021   1:40 AM             10 version.txt
aws s3 cp opatch_generic.jar s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/
aws s3 cp README.txt s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/
aws s3 cp version.txt s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/

aws s3 cp s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/ s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/oracle/downloads/6880880/ --recursive


    Directory: C:\users\User01\Downloads\Caffo9203
Mode                LastWriteTime         Length Name
----                -------------         ------ ----
d-----       10/28/2021   5:21 PM                AM
d-----        7/17/2017   5:06 AM                DLL
d-----        7/17/2017   5:06 AM                DOC
d-----       10/28/2021   5:23 PM                FRAME
d-----       10/28/2021   5:23 PM                GENALL
d-----        7/17/2017   5:06 AM                Gifs
d-----        7/17/2017   5:06 AM                GRAPH
d-----        11/2/2019   9:38 PM                ICONS
d-----        7/17/2017   5:06 AM                Java
d-----        7/17/2017   5:06 AM                OLB
d-----       10/28/2021   5:23 PM                Pll
d-----        7/17/2017   5:06 AM                SQL
d-----        7/17/2017   5:06 AM                TEMPLATE
------       10/28/2021   5:24 PM           6148 .DS_Store


aws s3 sync DLL/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/DLL/
aws s3 sync DOC/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/DOC/
aws s3 sync FRAME/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/FRAME/
aws s3 sync GENALL/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/GENALL/
aws s3 sync Gifs/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/Gifs/
aws s3 sync GRAPH/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/GRAPH/
aws s3 sync ICONS/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/ICONS/
aws s3 sync Java/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/Java/
aws s3 sync OLB/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/OLB/
aws s3 sync Pll/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/Pll/
aws s3 sync SQL/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/SQL/
aws s3 sync TEMPLATE/ s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/TEMPLATE/

aws s3 cp s3://lvk-poc-oracle-binaries/oracle/downloads/6880880/Caffo9203/ s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/oracle/downloads/6880880/Caffo9203/ --recursive

d-----        7/20/2021  12:43 PM                WLS_SPB_12.2.1.4.210716
aws s3 sync WLS_SPB_12.2.1.4.210716/ s3://lvk-poc-oracle-binaries/oracle/downloads/WLS_SPB_12.2.1.4.210716/

aws s3 cp s3://lvk-poc-oracle-binaries/oracle/downloads/WLS_SPB_12.2.1.4.210716/ s3://non-prod-csa-lvk-be-ora-lvkbegenericbucket4acd9f-1k5goeqtja28d/oracle/downloads/WLS_SPB_12.2.1.4.210716/ --recursive

Instructions:
We have this dir structure on EC2:
    Directory: C:\users\Downloads\MYFOLDER
Mode                LastWriteTime         Length Name
----                -------------         ------ ----
d-----       10/28/2021   5:21 PM                MYFOLDER

Just do this:
aws s3 sync MYFOLDER/ s3://your-s3-bucket/downloads/MYFOLDER/

Now we have to copy this to another account:
aws s3 cp s3://your-s3-bucket/downloads/MYFOLDER/ s3://your-s3-bucket/downloads/MYFOLDER/ --recursive
"ok, access denied, just think for one moment, why?"

Add this policy in the source account to every s3 bucket policy you need to copy to the destination account:

{
    "Version": "2012-10-17",
    "Id": "Policy",
    "Statement": [
        {
            "Sid": "statement",
            "Effect": "Allow",
            "Principal": {
                "AWS": "arn:aws:iam::destiny-account:root"
            },
            "Action": "s3:*",
            "Resource": [
                "arn:aws:s3:::your-bucket-source-account/*",
                "arn:aws:s3:::your-bucket-source-account"
            ]
        }
    ]
}

Done!
