#!/bin/bash


#echo "echo "1" to preserve the cdk.out folder "2" if you want to remove it"
#select YN in "KEEP" "REMOVE"; do
#    case $YN in
#        KEEP ) make install; break;;
#        REMOVE ) exit;;
#    esac
#done

#!/bin/sh
#pre or post in scrips-pre-or-post-in-cdk.json: "app": "sh cdk.sh pre && npx ts-node bin/stacks.ts && sh cdk.sh post"
# && sh bin/snyk-scan.sh post
#set -e
#set -o pipefail
#if [[ $? -ne 0 ]] ; then { echo "❌ Failed to scan dependencies, aborting." ; exit 1; } fi

#RETURNVALUE=$?
#DATEANDTIME=$(date)
#
#echo "it is today: $DATEANDTIME"
#echo
#
#echo the latest version of snyk will be installed...
#npm i -g snyk@latest
#echo snyk version:; snyk version
#if ! npm i -g snyk@latest ; then { echo "❌ Failed to install Snyk, aborting." ; exit 1; } fi
#echo ✅ snyk installed succesful!
#echo
#
#cd ..||return; echo check current dir is:; pwd
#echo
#
#echo now scanning npm dependencies with snyk...
#snyk test
#if ! snyk test ; then { echo "❌ Failed to scan dependencies, aborting." ; exit 1; } fi
#echo ✅ npm dependencies scan finished!
#echo
#
#echo synthesize cdk stacks and copy .snyk policy file to cdk.out folder
#cdk synth -q
#if ! cdk synth -q ; then { echo "❌ Failed to synthesize stacks, aborting." ; exit 1; } fi
#echo ✅ cdk synth is finished!
#echo
#cp -Rf .snyk cdk.out/.snyk
#if ! cp -Rf .snyk cdk.out/.snyk ; then { echo "❌ Failed to copy .snyk policy file to cdk.out folder, aborting." ; exit 1; } fi
#echo ✅ the .snyk policy file is succesful copied to the cdk.out folder!
#echo
#
#echo scan the cloudformation templates for misconfigurations and vulnerabilties...
#snyk iac test ./cdk.out --json-file-output=./snyk-iac-reports/snyk-iac-scan-reports.json
#if ! snyk iac test ./cdk.out --json-file-output=./snyk-iac-reports/snyk-iac-scan-reports.json ; then { echo "❌ Failed to scan the cloudformation templates, aborting." ; exit 1; } fi
#echo ✅ scan completed!
#echo
#
#printf "\e[1;100mthe detailed snyk scan report can be found in the snyk-iac-reports folder\e[0m"; echo
#echo
#
#echo "echo "1" to preserve the cdk.out folder "2" if you want to remove it"
#select YN in "KEEP" "REMOVE"; do
#    case $YN in
#        KEEP ) exit 1;; echo
#        REMOVE ) rm -rvf cdk.out; break;; echo ✅ the cdk.out folder was successful removed!
#    esac
#done

#echo removing the temp cdk.out folder and content
#rm -rvf cdk.out
#if ! rm -rvf cdk.out ; then { echo "❌ Failed to remove the cdk.out folder, aborting." ; exit 1; } fi
#echo ✅ the cdk.out folder was successful removed!
#echo


#echo "select 1 to preserve the cdk.out folder, select 2 if you want to remove the cdk.out folder."
#select YN in "KEEP" "REMOVE"; do
#    case $YN in
#        KEEP ) exit;;
#        REMOVE ) rm -rvf cdk.out; break;;
#    esac
#done
#
#
##!/bin/bash
#PHASE=$1
#case "$PHASE" in
#    pre)
#            # Do something
#            ;;
#    post)
#            # Do something
#            ;;
#    *)
#            echo "Please provide a valid cdk_hooks phase"
#            exit 64
#esac

if snyk iac test | grep -Fxq 'found 0 issues'; then
  echo "exists"
else
  echo "doesn't exist"
fi
