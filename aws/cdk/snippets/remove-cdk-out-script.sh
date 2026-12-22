#!/bin/sh

echo "select 1 to KEEP the cdk.out folder, select 2 if you want to REMOVE the cdk.out folder."
select YN in "KEEP" "REMOVE"; do
    case $YN in
        KEEP ) exit;;
        REMOVE ) rm -rvf ./cdk.out; break;;
    esac
done


#echo "Do you wish to install this program?"
#select yn in "Yes" "No";
#do
#    case $yn in
#        Yes ) make install; break;;
#        No ) exit;;
#    esac
#done


#select YN in "KEEP" "REMOVE"; do
#while [ "$YN" != "YES" ]; do
#  echo "select 1 to KEEP the cdk.out folder, select 2 if you want to REMOVE the cdk.out folder, acknowledge with YES."
#  echo "1) KEEP"
#  echo "2) REMOVE"
#  read -r case;
#    case $case in
#
#        1 ) echo "You selected KEEP is that ok?"
#          read -r YN
#          exit;;
#        2 ) echo "You selected REMOVE is that ok?"
#          read -r YN
#          rm -rvf cdk.out; break;;
#    esac
#done