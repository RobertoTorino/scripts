#!/bin/bash -xe

pwd
sudo su -
cd /appl/profiel/bin
aws s3api copy-object non-prod-csa-lvk-be-linu-lvkbelinuxscriptsbuckete-ylozxsrdsqwy.s3.eu-west-1.amazonaws.com/Unix/dppuaplp01/appl/profiel/bin/ ./ --recursive
chmod u=rwx *
https://non-prod-csa-lvk-be-linu-lvkbelinuxscriptsbuckete-ylozxsrdsqwy.s3.eu-west-1.amazonaws.com/Unix/dppuaplp01/appl/profiel/bin/
cd /appl/sys/bin
aws s3 cp non-prod-csa-lvk-be-linu-lvkbelinuxscriptsbuckete-ylozxsrdsqwy/Unix/dppuaplp01/appl/sys/bin/ ./ --recursive
chmod u=rwx *
