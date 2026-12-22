#!/bin/zsh

cd .. || return
#Last tested on 10.10.5
userList=$(dscl . -list /Users | grep -v "_" | grep -v "daemon" | grep -v "nobody" | grep -v "root" | awk -F '/' '{print $NF}')

##Deleting Chrome Preferences
#for a in $userList ; do
#      rm -rf /Users/"$a"/Library/Application Support/Google/Chrome
#done
