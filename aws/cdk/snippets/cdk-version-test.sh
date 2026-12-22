#!/bin/bash
#Package  Current  Wanted  Latest  Location              Depended by
#aws-cdk   2.31.1  2.31.1  2.32.1  node_modules/aws-cdk  cdk

#cat /dev/null > cdk-version.txt
#echo global installed; cdk --version | xargs
#echo "local installed"
#grep '"aws-cdk"' package.json | awk -F'"' '{print "cdk-version-"$4""}'
#printf "local installed "
#npm outdated aws-cdk | while read -r c1 c2 c3 c4 c5 c6; do echo "$c2"; done

 npm outdated aws-cdk | while read -r c1 c2 c3 c4 c5 c6; do echo "$c4"; done
 npm outdated aws-cdk | while read -r c1 c2 c3 c4 c5 c6; do echo "cdk-version-$c4" >> cdk-version.txt; done
 grep '"Latest"' cdk-version.txt | awk '{print "cdk-version-"$3""}'


#npm outdated aws-cdk | while read -r c1 c2 c3 c4 c5 c6; do echo "$c2" | tr '\n' ' '; done && echo
#npm outdated aws-cdk | while read -r c1 c2 c3 c4 c5 c6; do echo "$c4" | tr '\n' ' '; done && echo
